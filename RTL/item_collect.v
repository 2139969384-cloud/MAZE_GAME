`timescale 1ns / 1ns

module item_collect(
    input  wire       vga_clk,
    input  wire       sys_rst_n,
    input  wire [2:0] screen_state,
    input  wire       map_on,
    input  wire [9:0] player_x,
    input  wire [9:0] player_y,
    input  wire [9:0] pix_x,
    input  wire [9:0] pix_y,
    output wire       diamond_bit, 
    output wire       all_collected
);

//localparam MAP1 = 3'd1;
localparam MAP2 = 3'd2;

//diamond position
localparam MAP2_D0_X = 10'd32;
localparam MAP2_D0_Y = 10'd384;
localparam MAP2_D1_X = 10'd256;
localparam MAP2_D1_Y = 10'd96;
localparam MAP2_D2_X = 10'd544;
localparam MAP2_D2_Y = 10'd64;


reg collected_D0;
reg collected_D1;
reg collected_D2;

always @(posedge vga_clk or negedge sys_rst_n) begin
    if (!sys_rst_n) begin
        collected_D0 <= 1'b0;
        collected_D1 <= 1'b0;
        collected_D2 <= 1'b0;
    end
    else if (map_on || (screen_state != MAP2)) begin
        collected_D0 <= 1'b0;
        collected_D1 <= 1'b0;
        collected_D2 <= 1'b0;
    end
    else begin
        if ((player_x == MAP2_D0_X) && (player_y == MAP2_D0_Y)) collected_D0 <= 1'b1;
        else if ((player_x == MAP2_D1_X) && (player_y == MAP2_D1_Y)) collected_D1 <= 1'b1;
        else if ((player_x == MAP2_D2_X) && (player_y == MAP2_D2_Y)) collected_D2 <= 1'b1;
        else begin
            collected_D0 <= collected_D0 + 1'b0;
            collected_D1 <= collected_D1 + 1'b0;
            collected_D2 <= collected_D2 + 1'b0; // +0 no change

        end
    end
end

assign all_collected = collected_D0 & collected_D1 & collected_D2; // to game_fsm

reg [31:0] diam [0:31];
initial begin
    diam[ 0] = 32'b00000000000000000000000000000000;
    diam[ 1] = 32'b00000000000000000000000000000000;
    diam[ 2] = 32'b00000000000000000000000000000000;
    diam[ 3] = 32'b00000000000000000000000000000000;
    diam[ 4] = 32'b00000000000000000000000000000000;
    diam[ 5] = 32'b00000000111111111111111100000000;
    diam[ 6] = 32'b00000001100001000010000110000000;
    diam[ 7] = 32'b00000011000011000011000011000000;
    diam[ 8] = 32'b00000110000010000001000001100000;
    diam[ 9] = 32'b00001100000010000001000000110000;
    diam[10] = 32'b00011000000110000001100000011000;
    diam[11] = 32'b00110000000100000000100000001100;
    diam[12] = 32'b01100000001100000000110000000110;
    diam[13] = 32'b11000000001000000000010000000011;
    diam[14] = 32'b11111111111111111111111111111111;
    diam[15] = 32'b10000000001000000000010000000001;
    diam[16] = 32'b11000000001000000000010000000011;
    diam[17] = 32'b01100000001100000000110000000110;
    diam[18] = 32'b00110000000100000000100000001100;
    diam[19] = 32'b00011000000100000000100000011000;
    diam[20] = 32'b00001100000110000001100000110000;
    diam[21] = 32'b00000110000010000001000001100000;
    diam[22] = 32'b00000011000010000001000011000000;
    diam[23] = 32'b00000001100011000011000110000000;
    diam[24] = 32'b00000000110001000010001100000000;
    diam[25] = 32'b00000000011001000010011000000000;
    diam[26] = 32'b00000000001101100110110000000000;
    diam[27] = 32'b00000000000110100101100000000000;
    diam[28] = 32'b00000000000011111111000000000000;
    diam[29] = 32'b00000000000000111100000000000000;
    diam[30] = 32'b00000000000000000000000000000000;
    diam[31] = 32'b00000000000000000000000000000000;
end

wire in_d0 = (pix_x >= MAP2_D0_X) && (pix_x < MAP2_D0_X + 10'd32) && (pix_y >= MAP2_D0_Y) && (pix_y < MAP2_D0_Y + 10'd32);
wire in_d1 = (pix_x >= MAP2_D1_X) && (pix_x < MAP2_D1_X + 10'd32) && (pix_y >= MAP2_D1_Y) && (pix_y < MAP2_D1_Y + 10'd32);
wire in_d2 = (pix_x >= MAP2_D2_X) && (pix_x < MAP2_D2_X + 10'd32) && (pix_y >= MAP2_D2_Y) && (pix_y < MAP2_D2_Y + 10'd32);

// whether draw the diamond or not (1 == draw)  if collected -> draw==0 
wire draw_d0 = (screen_state == MAP2) && !collected_D0 && in_d0;
wire draw_d1 = (screen_state == MAP2) && !collected_D1 && in_d1;
wire draw_d2 = (screen_state == MAP2) && !collected_D2 && in_d2;

// calculate the row and col bit (32 = 2^5 bit width)
reg [4:0] row;
reg [4:0] col;

always @(*) begin
    if (draw_d0) begin
        row = pix_y - MAP2_D0_Y;
        col = pix_x - MAP2_D0_X;
    end
    else if (draw_d1) begin
        row = pix_y - MAP2_D1_Y;
        col = pix_x - MAP2_D1_X;
    end
    else if (draw_d2) begin
        row = pix_y - MAP2_D2_Y;
        col = pix_x - MAP2_D2_X;
    end
    else begin
        row = 5'd0;
        col = 5'd0;
    end
end

assign diamond_bit = (draw_d0|draw_d1|draw_d2) && diam[row][5'd31 - col];

endmodule