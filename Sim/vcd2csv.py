#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Convert an Icarus .vcd dump to CSV (same idea as the vcd2csv.py in the lab handout, needs vcdvcd).

usage: python vcd2csv.py <input.vcd> <output.csv> [full.signal.name ...]
Names are the full hierarchical names in the VCD, e.g. game_fsm_tb.screen_state[2:0].
With no names, export all signals in the top scope.
"""
import csv
import sys
from vcdvcd import VCDVCD


def main():
    src, dst = sys.argv[1], sys.argv[2]
    v = VCDVCD(src)
    if len(sys.argv) > 3:
        names = sys.argv[3:]
    else:
        top = src.replace('\\', '/').split('/')[-1].replace('.vcd', '')
        names = [k for k in v.references_to_ids
                 if k.count('.') == 1 and k.startswith(top + '.')]
    series = {n: v[n].tv for n in names}
    times = sorted({t for tv in series.values() for t, _ in tv} | {v.endtime})
    with open(dst, 'w', newline='', encoding='utf-8') as f:
        w = csv.writer(f)
        w.writerow(['time_ns'] + names)
        idx = {n: 0 for n in names}
        cur = {n: '' for n in names}
        for t in times:
            for n in names:
                tv = series[n]
                while idx[n] < len(tv) and tv[idx[n]][0] <= t:
                    cur[n] = tv[idx[n]][1]
                    idx[n] += 1
            w.writerow([t] + [cur[n] for n in names])
    print(f'{src} -> {dst}: {len(names)} signals, {len(times)} time points, 0..{v.endtime} ns')


if __name__ == '__main__':
    main()
