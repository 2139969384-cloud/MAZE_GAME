`timescale 1ns / 1ns

module game_fsm_tb();
reg       vga_clk;
reg       sys_rst_n;
reg       key_any;
reg [9:0] pix_x;
reg [9:0] pix_y;
reg [9:0] player_x;
reg [9:0] player_y;
reg       wall_bit;
reg       diamond_bit;
reg       slime_bit;
reg       slime_caught;
reg       all_collected;

wire [2:0] screen_state;
wire       map_on;
wire       map_select;// 0 == map1 1==map2
wire [2:0] obj_select;
wire       color_bit;


localparam BEGIN = 3'd0;
localparam MAP1 = 3'd1;
localparam MAP2 = 3'd2;
localparam WIN_SCREEN = 3'd3;
localparam FAIL_SCREEN = 3'd4;

localparam MAP1_GOAL_X = 10'd608;
localparam MAP1_GOAL_Y = 10'd64;
localparam MAP2_GOAL_X = 10'd608;
localparam MAP2_GOAL_Y = 10'd416;


game_fsm u_game_fsm(
    .vga_clk(vga_clk), 
    .sys_rst_n(sys_rst_n),
    .key_any(key_any),
    .pix_x(pix_x),
    .pix_y(pix_y),
    .player_x(player_x),
    .player_y(player_y),
    .wall_bit(wall_bit),
    .diamond_bit(diamond_bit),
    .slime_bit(slime_bit),
    .slime_caught(slime_caught),
    .all_collected(all_collected),
    .screen_state(screen_state),
    .map_on(map_on),
    .map_select(map_select),
    .obj_select(obj_select),
    .color_bit(color_bit)
);

initial begin
    vga_clk = 1'b0;
    forever #5 vga_clk = ~vga_clk;
end


initial begin
    $dumpfile("game_fsm_tb.vcd");
    $dumpvars(0, game_fsm_tb);
end

initial begin
    sys_rst_n = 1'b0;
    key_any = 1'b0;
    pix_x = 10'b0;
    pix_y = 10'b0;
    player_x = 10'b0;
    player_y = 10'b0;
    wall_bit = 1'b0;
    diamond_bit = 1'b0;
    slime_bit = 1'b0;
    slime_caught = 1'b0;
    all_collected = 1'b0;

    #10 sys_rst_n = 1'b1; // wait for the negedge of the vga_clk & in BEGIN
    #30; // see output signals in BEGIN

    key_any = 1'b1;
    #10 key_any = 1'b0; // BEGIN -> MAP1
    #30; // 3 vga_clk cycles. see outputs (map_on goes high in the first cycle)

    player_x = 10'd0; player_y = 10'd0; //MAP1, player is not at the goal point
    #30; //see outputs

    player_x = MAP1_GOAL_X; player_y = MAP1_GOAL_Y;// MAP1 -> MAP2
    #30;

    player_x = MAP2_GOAL_X; player_y = MAP2_GOAL_Y; 
    all_collected = 1'b0; slime_caught = 1'b0;
    #30; // reach the goal but do not collect all the diamonds. -> do not switch

    player_x = MAP2_GOAL_X; player_y = MAP2_GOAL_Y; 
    all_collected = 1'b1; slime_caught = 1'b0;
    #30; //MAP2 -> WIN

    key_any = 1'b1;
    #10 key_any = 1'b0; // WIN -> BEGIN
    #30; // in BEGIN, map_on should be 0

    // BEGIN -> MAP1 -> MAP2 -> FAIL 
    key_any = 1'b1;
    #10 key_any = 1'b0; // BEGIN -> MAP1
    #30;

    player_x = MAP1_GOAL_X; player_y = MAP1_GOAL_Y; // MAP1 -> MAP2
    #30;

    player_x = 10'd0; player_y = 10'd0;
    slime_caught = 1'b1; all_collected = 1'b0;
    #30; // MAP2 -> FAIL_SCREEN

    key_any = 1'b1;
    #10 key_any = 1'b0; // FAIL -> BEGIN
    #30;

    // COLOR CHECKING
    pix_x = 10'd110; pix_y = 10'd155; // inside TITLE
    #10; // obj_select = 1 and color_bit = 1

    pix_x = 10'd0; pix_y = 10'd0; //// not in any object, color_bit = 0
    #30;

    $finish;

end


endmodule