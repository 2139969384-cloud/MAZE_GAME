`timescale 1ns / 1ns

module color_renderer(
    input wire [2:0] obj_select,
    input wire       color_bit,  // 1 = have color   0 = BLACK
    output reg [15:0] rgb
);

    localparam RED           = 16'hF800;
    localparam LIGHT_BLUE    = 16'hA7FF;
    localparam GREEN         = 16'hB7E0;
    localparam BLACK         = 16'h0000;
    localparam WHITE         = 16'hFFFF;
    localparam DIAMOND_COLOR = 16'hF800; // RED

    localparam [2:0] OBJ_MAP     = 3'd0;
    localparam [2:0] OBJ_TEXT    = 3'd1;
    localparam [2:0] OBJ_ICE     = 3'd2;
    localparam [2:0] OBJ_FIRE    = 3'd3;
    localparam [2:0] OBJ_DIAMOND = 3'd4;
    localparam [2:0] OBJ_SLIME   = 3'd5;

always @(*) begin
    if (color_bit) begin
        case (obj_select)
            OBJ_MAP:     rgb = WHITE;
            OBJ_TEXT:    rgb = WHITE;
            OBJ_ICE:     rgb = LIGHT_BLUE;
            OBJ_FIRE:    rgb = RED;
            OBJ_DIAMOND: rgb = DIAMOND_COLOR;
            OBJ_SLIME:   rgb = GREEN;
            default:     rgb = BLACK;
        endcase
    end
    else rgb = BLACK;
end

endmodule