`timescale 1ns / 1ns

module slime_tb();
reg       vga_clk;
reg       sys_rst_n;
reg [2:0] screen_state;
reg       map_on;
reg [9:0] player_x;
reg [9:0] player_y;
reg [9:0] pix_x;
reg [9:0] pix_y;

wire slime_bit;
wire slime_caught;

slime #(.CNT_MAX(23'd10)) u_slime (
    .vga_clk(vga_clk),
    .sys_rst_n(sys_rst_n),
    .screen_state(screen_state),
    .map_on(map_on),
    .player_x(player_x),
    .player_y(player_y),
    .pix_x(pix_x),
    .pix_y(pix_y),
    .slime_bit(slime_bit),
    .slime_caught(slime_caught)
);

initial begin
    vga_clk = 1'b0;
    forever #5 vga_clk = ~vga_clk;
end

initial begin
    $dumpfile("slime_tb.vcd");
    $dumpvars(0, slime_tb);
end

initial begin
    sys_rst_n = 1'b0;
    screen_state = 3'd2; // MAP2
    map_on = 1'b0;
    player_x = 10'd0;
    player_y = 10'd0;
    pix_x = 10'd0;
    pix_y = 10'd0;

    #10 sys_rst_n = 1'b1;

    //color
    pix_x = 448; pix_y = 416; // green color bit (1 in ROM)-> slime_bit = 1
    #10;

    pix_x = 448 + 4; pix_y = 416 + 9; // 0 in ROM -> slime_bit = 0
    #10;

    pix_x = 448 + 32; pix_y = 416; // outside -> slime_bit = 0
    #10;

    // map_on
    map_on = 1'b1;
    #10 map_on = 1'b0;
    pix_x = 448; pix_y = 416;
    #10; // slime_bit = 1

    // check moving and catching
    player_x = 0; player_y = 0;
    #20; // slime_caught = 0
    player_x = 448 - 32; player_y = 416; // slime only needs to move one grid
    #80; // slime_caught = 1  (100-20-10-10 > 80 )

    // No appearing in other screen state
    screen_state = 3'd1; // test MAP1
    #20; // slime_bit = 0, slime_caught = 1

    $finish;
end

endmodule