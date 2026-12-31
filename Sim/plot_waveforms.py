#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Redraw the waveforms from the CSV made by vcd2csv.py (matplotlib), same style as the Lab reports.

GTKWave was only used for debugging. Every figure in the report is plotted from VCD data.
Output: fig7_wave_game_fsm.png / fig8_wave_item_collect.png / fig9_wave_slime.png
"""
import csv
import os
from matplotlib import pyplot as plt
from matplotlib.patches import Polygon
from matplotlib.path import Path

HERE = os.path.dirname(os.path.abspath(__file__))
CSV = HERE + '/csv'
OUT = HERE + '/png'
os.makedirs(OUT, exist_ok=True)

BLUE = '#1F4FD8'     # clock
RED = '#D64545'      # reset
PURPLE = '#7B5CD6'   # state / object-code buses
ORANGE = '#E07B20'   # counter / coordinate buses
GREEN = '#2E8B57'    # control bits and flags
NAVY = '#33475B'     # other bits
LIGHT = '#EAEFF7'

# (full VCD name, label, kind, colour, value format)
SPECS = {
    7: ('game_fsm_tb', 'game_fsm_tb', [
        ('game_fsm_tb.vga_clk', 'vga_clk', 'clk', BLUE, None),
        ('game_fsm_tb.sys_rst_n', 'sys_rst_n', 'rst', RED, None),
        ('game_fsm_tb.key_any', 'key_any', 'bit', NAVY, None),
        ('game_fsm_tb.screen_state[2:0]', 'screen_state[2:0]', 'bus', PURPLE, 'b3'),
        ('game_fsm_tb.map_on', 'map_on', 'bit', GREEN, None),
        ('game_fsm_tb.map_select', 'map_select', 'bit', GREEN, None),
        ('game_fsm_tb.obj_select[2:0]', 'obj_select[2:0]', 'bus', ORANGE, 'b3'),
        ('game_fsm_tb.all_collected', 'all_collected', 'bit', GREEN, None),
        ('game_fsm_tb.slime_caught', 'slime_caught', 'bit', RED, None),
    ], 'game_fsm_tb.csv', 50),
    8: ('item_collect_tb', 'item_collect_tb', [
        ('item_collect_tb.vga_clk', 'vga_clk', 'clk', BLUE, None),
        ('item_collect_tb.sys_rst_n', 'sys_rst_n', 'rst', RED, None),
        ('item_collect_tb.map_on', 'map_on', 'bit', GREEN, None),
        ('item_collect_tb.screen_state[2:0]', 'screen_state[2:0]', 'bus', PURPLE, 'b3'),
        ('item_collect_tb.player_x[9:0]', 'player_x[9:0]', 'bus', ORANGE, 'dec'),
        ('item_collect_tb.player_y[9:0]', 'player_y[9:0]', 'bus', ORANGE, 'dec'),
        ('item_collect_tb.u_item_collect.collected_D0', 'collected_D0', 'bit', GREEN, None),
        ('item_collect_tb.u_item_collect.collected_D1', 'collected_D1', 'bit', GREEN, None),
        ('item_collect_tb.u_item_collect.collected_D2', 'collected_D2', 'bit', GREEN, None),
        ('item_collect_tb.all_collected', 'all_collected', 'bit', RED, None),
        ('item_collect_tb.diamond_bit', 'diamond_bit', 'bit', NAVY, None),
    ], 'item_collect_tb.csv', 50),
    9: ('slime_tb', 'slime_tb', [
        ('slime_tb.vga_clk', 'vga_clk', 'clk', BLUE, None),
        ('slime_tb.sys_rst_n', 'sys_rst_n', 'rst', RED, None),
        ('slime_tb.map_on', 'map_on', 'bit', GREEN, None),
        ('slime_tb.screen_state[2:0]', 'screen_state[2:0]', 'bus', PURPLE, 'b3'),
        ('slime_tb.u_slime.cnt[22:0]', 'cnt[22:0]', 'bus', ORANGE, 'dec'),
        ('slime_tb.u_slime.slime_x[9:0]', 'slime_x[9:0]', 'bus', ORANGE, 'dec'),
        ('slime_tb.u_slime.slime_y[9:0]', 'slime_y[9:0]', 'bus', ORANGE, 'dec'),
        ('slime_tb.u_slime.prefer_x', 'prefer_x', 'bit', NAVY, None),
        ('slime_tb.u_slime.can_move_x', 'can_move_x', 'bit', GREEN, None),
        ('slime_tb.u_slime.can_move_y', 'can_move_y', 'bit', GREEN, None),
        ('slime_tb.slime_caught', 'slime_caught', 'bit', RED, None),
    ], 'slime_tb.csv', 20),
}


def load(path):
    with open(path, newline='', encoding='utf-8') as f:
        rows = list(csv.reader(f))
    head = rows[0]
    col = {h: [] for h in head}
    for r in rows[1:]:
        for h, v in zip(head, r):
            col[h].append(v)
    return head, col


def segments(times, vals, endtime):
    """Compress samples into (start, end, value) segments, dropping repeats."""
    out = []
    start, val = times[0], vals[0]
    for t, v in zip(times[1:], vals[1:]):
        if v != val:
            out.append((start, t, val))
            start, val = t, v
    out.append((start, endtime, val))
    return [s for s in out if s[1] > s[0]]


def fmt_val(v, fmt, width):
    if v in ('', 'x', 'z'):
        return v or '-'
    try:
        n = int(v, 2)
    except ValueError:
        return v
    if fmt == 'dec':
        return str(n)
    return format(n, '0%db' % width)


def rounded_box_verts(x0, y0, w, h, rx, ry):
    """Polygon points for a rounded box; rx in ns, ry in row height, so the corner radius looks the same."""
    rx, ry = min(rx, w / 2), min(ry, h / 2)
    pts = []
    corners = [(x0 + w, y0 + h, -90, 0, 1, 1),
               (x0 + w, y0, 0, 90, 1, -1),
               (x0, y0, 90, 180, -1, -1),
               (x0, y0 + h, 180, 270, -1, 1)]
    import math
    for cx, cy, a0, a1, sx, sy in corners:
        # centre
        px, py = cx - sx * rx, cy - sy * ry
        for k in range(6):
            a = math.radians(a0 + (a1 - a0) * k / 5)
            pts.append((px + rx * math.cos(a), py + ry * math.sin(a)))
    return pts


def draw(fig, ax, y, label, segs, kind, color, fmt, width, endtime, px_scale):
    ax.text(-0.012 * endtime, y, label, ha='right', va='center',
            fontsize=9, color='#202830', clip_on=False)
    if kind in ('clk', 'rst', 'bit'):
        xs, ys = [], []
        for t0, t1, v in segs:
            lv = 1 if v == '1' else 0
            yy = y + 0.26 - 0.52 * lv
            xs += [t0, t1]
            ys += [yy, yy]
        ax.step(xs, ys, where='post', color=color, linewidth=1.7, zorder=3)
        ax.plot([0, endtime], [y - 0.26, y - 0.26], color='#D8DEE7', linewidth=0.6, zorder=1)
        ax.plot([0, endtime], [y + 0.26, y + 0.26], color='#D8DEE7', linewidth=0.6, zorder=1)
    else:
        # px_scale = pixels per ns / pixels per row, used for the corner radius
        rx_per_px = endtime / (0.775 * fig.get_figwidth() * fig.dpi)
        for t0, t1, v in segs:
            w = t1 - t0
            rx = 5 * rx_per_px
            ry = 5 / px_scale
            verts = rounded_box_verts(t0 + 0.35, y - 0.30,
                                      max(w - 0.7, 0.3), 0.60, rx, ry)
            ax.add_patch(Polygon(verts, closed=True, linewidth=1.0,
                                 edgecolor=color, facecolor=color + '22', zorder=2))
            if w > 0.045 * endtime:
                ax.text((t0 + t1) / 2, y, fmt_val(v, fmt, width),
                        ha='center', va='center', fontsize=8,
                        color=color, fontweight='bold', zorder=3)


def main():
    for num, (_, tb, specs, csvname, tick) in SPECS.items():
        head, col = load(os.path.join(CSV, csvname))
        times = [float(t) for t in col['time_ns']]
        endtime = times[-1]
        n = len(specs)
        h = 0.42 * n + 0.95
        fig = plt.figure(figsize=(11.5, h), dpi=300, facecolor='white')
        ax = fig.add_axes([0.205, 0.10, 0.775, 0.78])
        ax.set_xlim(0, endtime)
        ax.set_ylim(n + 0.15, -0.75)
        ax.set_xticks(list(range(0, int(endtime) + 1, tick)))
        ax.xaxis.tick_top()
        ax.tick_params(axis='x', top=True, labeltop=True, bottom=False,
                       labelbottom=False, labelsize=8, length=3, color='#8895A5',
                       pad=3)
        ax.set_yticks([])
        ax.grid(axis='x', linestyle=':', color='#C8D0DC', linewidth=0.7, zorder=0)
        for s in ax.spines.values():
            s.set_visible(False)
        ax.spines['top'].set_visible(True)
        ax.spines['top'].set_color('#8895A5')
        ax.spines['top'].set_linewidth(0.7)

        px_per_row = (0.78 * h * fig.dpi) / (n + 0.9)
        for i, (full, label, kind, color, fmt) in enumerate(specs):
            if full not in col:
                raise KeyError('%s not in %s' % (full, csvname))
            segs = segments(times, col[full], endtime)
            width = 3 if fmt == 'b3' else 10
            draw(fig, ax, float(i), label, segs, kind, color, fmt, width,
                 endtime, px_per_row)

        fig.text(0.012, 0.965, '(a) %s' % tb, fontsize=10.5,
                 fontweight='bold', color='#202830')
        fig.text(0.988, 0.965, 'clk = 10 ns / %d ns' % int(endtime),
                 ha='right', fontsize=8.5, color='#5A6472')
        fig.text(0.012, 0.012, 'Plotted from %s.vcd (VCD -> CSV -> matplotlib); GTKWave used for debugging only.'
                 % tb, fontsize=7, color='#7A8492')
        dst = os.path.join(OUT, {
            7: 'fig7_wave_game_fsm.png', 8: 'fig8_wave_item_collect.png',
            9: 'fig9_wave_slime.png'}[num])
        fig.savefig(dst, dpi=300, facecolor='white')
        plt.close(fig)
        print('wrote', dst, '(%d signals, 0..%d ns)' % (n, int(endtime)))


if __name__ == '__main__':
    main()
