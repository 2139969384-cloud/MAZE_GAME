`timescale 1ns / 1ns

module player_ctrl_tb();

reg vga_clk;
reg sys_rst_n;
reg [2:0] screen_state;
reg map_on;
reg key_up;
reg key_down;
reg key_left;
reg key_right;
reg can_move;
wire [9:0] player_x;
wire [9:0] player_y;
wire [9:0] check_x;
wire [9:0] check_y;

player_ctrl u_player_ctrl (
    .vga_clk(vga_clk),
    .sys_rst_n(sys_rst_n),
    .screen_state(screen_state),
    .map_on(map_on),
    .key_up(key_up),
    .key_down(key_down),
    .key_left(key_left),
    .key_right(key_right),
    .can_move(can_move),
    .player_x(player_x),
    .player_y(player_y),
    .check_x(check_x),
    .check_y(check_y)
);

initial begin
    vga_clk = 1'b0;
    forever #5 vga_clk = ~vga_clk;
end

initial begin
    $dumpfile("player_ctrl_tb.vcd");
    $dumpvars(0, player_ctrl_tb);
end

initial begin
    sys_rst_n = 1'b0;
    screen_state = 3'd1; // MAP1
    map_on = 1'b0;
    key_up = 1'b0; key_down = 1'b0; key_left = 1'b0; key_right = 1'b0;
    can_move = 1'b1;
    #20 sys_rst_n = 1'b1; // start tile (0, 384)
    #20;

    // candidate is combinational, position is registered one clock later
    key_right = 1'b1;
    #10; // check_x should be 32 now
    key_right = 1'b0;
    #20;

    key_up = 1'b1;
    #10;
    key_up = 1'b0;
    #20;

    // a blocked move must hold the position
    can_move = 1'b0;
    key_right = 1'b1;
    #30;
    key_right = 1'b0;
    can_move = 1'b1;
    #20;

    // map_on loads the start tile of the map being entered
    screen_state = 3'd2; // MAP2
    map_on = 1'b1;
    #10 map_on = 1'b0;
    #20; // (0, 64)

    // no movement outside MAP1 / MAP2
    screen_state = 3'd3; // WIN
    key_right = 1'b1;
    #30;
    key_right = 1'b0;
    #20;
    $finish;
end

endmodule
