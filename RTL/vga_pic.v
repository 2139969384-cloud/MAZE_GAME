`timescale 1ns / 1ns

module vga_pic(
    input  wire        vga_clk,
    input  wire        sys_rst_n,
    input  wire [9:0]  pix_x, 
    input  wire [9:0]  pix_y, 
    input  wire        key_up,
    input  wire        key_down,
    input  wire        key_left,
    input  wire        key_right,
    output wire [15:0] pix_data
);

    wire [9:0] px = pix_x - 10'd1;
    wire [9:0] py = pix_y;

    wire key_any = key_up | key_down | key_left | key_right;

    wire [2:0] screen_state;
    wire map_on; 
    wire map_select; 
    wire [2:0] obj_select; 
    wire color_bit;
    wire [9:0] player_x;
    wire [9:0] player_y;
    wire [9:0] check_x;
    wire [9:0] check_y;
    wire can_move;
    wire wall_bit;
    wire diamond_bit;
    wire all_collected;
    wire slime_bit;
    wire slime_caught;
    
    game_fsm u_game_fsm (
        .vga_clk       (vga_clk),
        .sys_rst_n     (sys_rst_n),
        .key_any       (key_any),
        .pix_x         (px),
        .pix_y         (py),
        .player_x      (player_x),
        .player_y      (player_y),
        .wall_bit      (wall_bit),
        .diamond_bit   (diamond_bit),
        .slime_bit     (slime_bit),
        .slime_caught  (slime_caught),
        .all_collected (all_collected),
        .screen_state  (screen_state),
        .map_on        (map_on),
        .map_select    (map_select),
        .obj_select    (obj_select),
        .color_bit     (color_bit)
    );

    player_ctrl u_player_ctrl (
        .vga_clk      (vga_clk),
        .sys_rst_n    (sys_rst_n),
        .screen_state (screen_state),
        .map_on       (map_on),
        .key_up       (key_up),
        .key_down     (key_down),
        .key_left     (key_left),
        .key_right    (key_right),
        .can_move     (can_move),
        .player_x     (player_x),
        .player_y     (player_y),
        .check_x      (check_x),
        .check_y      (check_y)
    );

    maze_maps u_maze_maps (
        .pix_x      (px),
        .pix_y      (py),
        .check_x    (check_x[9:0]),
        .check_y    (check_y[9:0]),
        .map_select (map_select),
        .wall_bit   (wall_bit),
        .can_move   (can_move)
    );

    item_collect u_item_collect (
        .vga_clk       (vga_clk),
        .sys_rst_n     (sys_rst_n),
        .screen_state  (screen_state),
        .map_on        (map_on),
        .player_x      (player_x),
        .player_y      (player_y),
        .pix_x         (px),
        .pix_y         (py),
        .diamond_bit   (diamond_bit),
        .all_collected (all_collected)
    );
    
    slime u_slime (
        .vga_clk      (vga_clk),
        .sys_rst_n    (sys_rst_n),
        .screen_state (screen_state),
        .map_on       (map_on),
        .player_x     (player_x),
        .player_y     (player_y),
        .pix_x        (px),
        .pix_y        (py),
        //.in_slime     (in_slime),
        .slime_bit    (slime_bit),
        .slime_caught (slime_caught)
    );

    color_renderer u_color_renderer (
        .obj_select (obj_select),
        .color_bit  (color_bit),
        .rgb        (pix_data)
    );

endmodule
