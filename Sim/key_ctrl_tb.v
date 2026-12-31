`timescale 1ns / 1ns

module key_ctrl_tb();

reg vga_clk;
reg sys_rst_n;
reg key_in;
wire key_press;

// short threshold so one press only takes 10 clocks
key_ctrl #(.CNT_20MS_MAX(9)) u_key_ctrl (
    .vga_clk(vga_clk),
    .sys_rst_n(sys_rst_n),
    .key_in(key_in),
    .key_press(key_press)
);

initial begin
    vga_clk = 1'b0;
    forever #5 vga_clk = ~vga_clk;
end

initial begin
    $dumpfile("key_ctrl_tb.vcd");
    $dumpvars(0, key_ctrl_tb);
end

initial begin
    sys_rst_n = 1'b0;
    key_in = 1'b1; // not pressed (active low)
    #20 sys_rst_n = 1'b1;

    // clean press and hold
    #20 key_in = 1'b0;
    #250; // key_flag should rise after 10 clocks
    key_in = 1'b1;
    #100;

    // bounce: a few short pulses then a stable contact
    #10 key_in = 1'b0;
    #10 key_in = 1'b1;
    #10 key_in = 1'b0;
    #10 key_in = 1'b1;
    #10 key_in = 1'b0;
    #250;
    key_in = 1'b1;
    #100;

    // press again after release, should give one more pulse
    #10 key_in = 1'b0;
    #250;
    key_in = 1'b1;
    #100;
    $finish;
end

endmodule
