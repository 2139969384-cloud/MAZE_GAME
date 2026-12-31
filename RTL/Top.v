`timescale 1ns / 1ns

module Top(
    input  wire        sys_clk,
    input  wire        sys_rst_n, 
    input  wire        btn_up,      // B2
    input  wire        btn_down,    // B3
    input  wire        btn_left,    // B4
    input  wire        btn_right,   // B5
    output wire        hsync,
    output wire        vsync,
    output wire [15:0] rgb
);

    wire        vga_clk;
    wire [9:0]  pix_x;
    wire [9:0]  pix_y;
    wire [15:0] pix_data;

    wire key_up, key_down, key_left, key_right;

    pll u_pll (
        .sys_clk   (sys_clk),
        .sys_rst_n (sys_rst_n),
        .vga_clk   (vga_clk)
    );

    key_ctrl u_key_up (
        .vga_clk   (vga_clk),
        .sys_rst_n (sys_rst_n),
        .key_in    (btn_up),
        .key_press (key_up)
    );

    key_ctrl u_key_down (
        .vga_clk   (vga_clk),
        .sys_rst_n (sys_rst_n),
        .key_in    (btn_down),
        .key_press (key_down)
    );

    key_ctrl u_key_left (
        .vga_clk   (vga_clk),
        .sys_rst_n (sys_rst_n),
        .key_in    (btn_left),
        .key_press (key_left)
    );

    key_ctrl u_key_right (
        .vga_clk   (vga_clk),
        .sys_rst_n (sys_rst_n),
        .key_in    (btn_right),
        .key_press (key_right)
    );

    vga_ctrl u_vga_ctrl (
        .vga_clk   (vga_clk),
        .sys_rst_n (sys_rst_n),
        .pix_data  (pix_data),
        .pix_x     (pix_x),
        .pix_y     (pix_y),
        .hsync     (hsync),
        .vsync     (vsync),
        .rgb       (rgb)
    );

    vga_pic u_vga_pic (
        .vga_clk   (vga_clk),
        .sys_rst_n (sys_rst_n),
        .pix_x     (pix_x),
        .pix_y     (pix_y),
        .key_up    (key_up),
        .key_down  (key_down),
        .key_left  (key_left),
        .key_right (key_right),
        .pix_data  (pix_data)
    );

endmodule