`timescale 1ns / 1ns

module item_collect_tb();

reg       vga_clk;
reg       sys_rst_n;
reg [2:0] screen_state;
reg       map_on;
reg [9:0] player_x;
reg [9:0] player_y;
reg [9:0] pix_x;
reg [9:0] pix_y;

wire diamond_bit;
wire all_collected;

item_collect u_item_collect (
    .vga_clk(vga_clk),
    .sys_rst_n(sys_rst_n),
    .screen_state(screen_state),
    .map_on(map_on),
    .player_x(player_x),
    .player_y(player_y),
    .pix_x(pix_x),
    .pix_y(pix_y),
    .diamond_bit(diamond_bit),
    .all_collected(all_collected)
);

initial begin
    vga_clk = 1'b0;
    forever #5 vga_clk = ~vga_clk;
end

initial begin
    $dumpfile("item_collect_tb.vcd");
    $dumpvars(0, item_collect_tb);
end

initial begin
    sys_rst_n = 1'b0;
    screen_state = 3'd2; // MAP2
    map_on = 1'b0;
    player_x = 10'd0;
    player_y = 10'd0;
    pix_x = 10'd0;
    pix_y = 10'd0;

    // display logic:

    #10 sys_rst_n = 1'b1; // release reset, still in MAP2
    #30; //all_collected=0

    //All three diamonds appear when player do not collect
    pix_x = 32 + 14; pix_y = 384 + 14; // in D0
    #10; // diamond_bit should be 1

    pix_x = 32 - 1; pix_y = 384 - 1; // outside D0 line
    #10; // diamond_bit should be 0

    pix_x = 256 + 14; pix_y = 96 + 14; // in D1 line
    #10; // diamond_bit should be 1

    pix_x = 544 + 14; pix_y = 64 + 14; // in D2 line
    #10; // diamond_bit should be 1

    player_x = 32; player_y = 384; // collect D0
    #30; 
    player_x = 0; player_y = 0;
    #30;

    pix_x = 32 + 14; pix_y = 384 + 14; 
    #10; // diamond_bit should be 0 (disappear)

    // makeing all_collect = 1:
    player_x = 256; player_y = 96; // collect D1
    #30; // all_collected still 0

    player_x = 544; player_y = 64; // collect D2
    #30; // see all_collected=1

    //map_on refresh logic:
    map_on = 1'b1;
    #10 map_on = 1'b0;
    #30; // all_collected should be 0, diamonds reappear

    pix_x = 32 + 14; pix_y = 384 + 14;
    #10; // diamond_bit should be 1
    pix_x = 256 + 14; pix_y = 96 + 14;
    #10; // diamond_bit should be 1
    pix_x = 544 + 14; pix_y = 64 + 14;
    #10; // diamond_bit should be 1

    // diamonds not show in other (for example MAP1)
    screen_state = 3'd1;
    #30; // all_collected=0, diamond_bit=0

    pix_x = 32 + 14; pix_y = 384 + 14;
    #30; // diamond_bit should be 0 in MAP1

    $finish;
end

endmodule