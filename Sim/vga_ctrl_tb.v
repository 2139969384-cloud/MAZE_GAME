`timescale 1ns / 1ns

module vga_ctrl_tb();

reg vga_clk;
reg sys_rst_n;
reg [15:0] pix_data;
wire [9:0] pix_x;
wire [9:0] pix_y;
wire hsync;
wire vsync;
wire [15:0] rgb;

vga_ctrl u_vga_ctrl (
    .vga_clk(vga_clk),
    .sys_rst_n(sys_rst_n),
    .pix_data(pix_data),
    .pix_x(pix_x),
    .pix_y(pix_y),
    .hsync(hsync),
    .vsync(vsync),
    .rgb(rgb)
);

initial begin
    vga_clk = 1'b0;
    forever #5 vga_clk = ~vga_clk;
end

initial begin
    $dumpfile("vga_ctrl_tb.vcd");
    $dumpvars(0, vga_ctrl_tb);
end

initial begin
    sys_rst_n = 1'b0;
    pix_data = 16'hF800;
    #20 sys_rst_n = 1'b1;

    // cnt_h 0..95 -> hsync=1, 96..143 is the back porch + left border
    // pix_x/pix_y stay at 3ff outside the active window
    // pix_data only reaches rgb while rgb_valid is high (from line 144)
    #20000; // 2000 clocks, enough to see one full line and the start of the next
    $finish;
end

endmodule
