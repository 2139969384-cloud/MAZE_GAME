`timescale 1ns / 1ns

module Top_tb();

reg sys_clk;
reg sys_rst_n;
reg btn_up;
reg btn_down;
reg btn_left;
reg btn_right;
wire hsync;
wire vsync;
wire [15:0] rgb;

Top u_Top (
    .sys_clk(sys_clk),
    .sys_rst_n(sys_rst_n),
    .btn_up(btn_up),
    .btn_down(btn_down),
    .btn_left(btn_left),
    .btn_right(btn_right),
    .hsync(hsync),
    .vsync(vsync),
    .rgb(rgb)
);

initial begin
    sys_clk = 1'b0;
    forever #10 sys_clk = ~sys_clk; // 50MHz board clock
end

initial begin
    $dumpfile("Top_tb.vcd");
    $dumpvars(0, Top_tb);
end

initial begin
    sys_rst_n = 1'b0;
    btn_up = 1'b1; btn_down = 1'b1; btn_left = 1'b1; btn_right = 1'b1;
    #40 sys_rst_n = 1'b1;

    // just check the wiring after reset: pll, vga_ctrl and the game all start
    // a full playthrough is too slow here (debounce is 500000 vga_clk cycles),
    // we did that one with the virtual board in RTL/sim instead
    #20000;

    // one direction key held low for a while, see key_ctrl react (slow)
    btn_right = 1'b0;
    #20000;
    btn_right = 1'b1;
    #200;
    $finish;
end

endmodule
