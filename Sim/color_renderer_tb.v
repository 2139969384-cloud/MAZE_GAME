`timescale 1ns / 1ns

module color_renderer_tb();

reg [2:0] obj_select;
reg color_bit;
wire [15:0] rgb;

color_renderer u_color_renderer (
    .obj_select(obj_select),
    .color_bit(color_bit),
    .rgb(rgb)
);

initial begin
    $dumpfile("color_renderer_tb.vcd");
    $dumpvars(0, color_renderer_tb);
end

initial begin
    obj_select = 3'd0;
    color_bit = 1'b0;
    #10 color_bit = 1'b1;

    // same codes as the localparams in color_renderer.v
    obj_select = 3'd0; #10; // OBJ_MAP    -> FFFF
    obj_select = 3'd1; #10; // OBJ_TEXT   -> FFFF
    obj_select = 3'd2; #10; // OBJ_ICE    -> A7FF
    obj_select = 3'd3; #10; // OBJ_FIRE   -> F800
    obj_select = 3'd4; #10; // OBJ_DIAMOND-> F800
    obj_select = 3'd5; #10; // OBJ_SLIME  -> B7E0
    obj_select = 3'd7; #10; // default    -> 0000

    color_bit = 1'b0;
    obj_select = 3'd2;
    #20; // rgb should be black no matter which code
    $finish;
end

endmodule
