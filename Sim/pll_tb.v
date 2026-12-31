`timescale 1ns / 1ns

module pll_tb();

reg sys_clk;
reg sys_rst_n;
wire vga_clk;

pll u_pll (
    .sys_clk(sys_clk),
    .sys_rst_n(sys_rst_n),
    .vga_clk(vga_clk)
);

initial begin
    sys_clk = 1'b0;
    forever #10 sys_clk = ~sys_clk; // 50MHz -> 20ns
end

initial begin
    $dumpfile("pll_tb.vcd");
    $dumpvars(0, pll_tb);
end

initial begin
    sys_rst_n = 1'b0;
    #40 sys_rst_n = 1'b1;

    // vga_clk should toggle once every two sys_clk edges
    #200;
    sys_rst_n = 1'b0; // reset in the middle
    #40 sys_rst_n = 1'b1;
    #200;
    $finish;
end

endmodule
