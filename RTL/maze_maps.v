`timescale 1ns / 1ns

// map && check can not go through the wall
module maze_maps(
    input  wire [9:0] pix_x,
    input  wire [9:0] pix_y, 
    input [9:0] check_x,
    input [9:0] check_y,
    input  wire  map_select,
    output reg  wall_bit,    // draw wall --> game_fsm 
    output reg can_move
);

reg [19:0] map_one [0:14];
reg [19:0] map_two [0:14];
    
initial begin
        map_one[ 0] = 20'b11111111111111111111;
        map_one[ 1] = 20'b10010001001010010001;
        map_one[ 2] = 20'b10000001001010110100;
        map_one[ 3] = 20'b11000101000010010111;
        map_one[ 4] = 20'b10010111000110000001;
        map_one[ 5] = 20'b10010001010011111011;
        map_one[ 6] = 20'b10110001111000010001;
        map_one[ 7] = 20'b10010001000001010001;
        map_one[ 8] = 20'b10011101001101011101;
        map_one[ 9] = 20'b11010001001001000001;
        map_one[10] = 20'b10010001001000001101;
        map_one[11] = 20'b10110000001000100101;
        map_one[12] = 20'b00010011111100110101;
        map_one[13] = 20'b10010000000000100101;
        map_one[14] = 20'b11111111111111111111;

        map_two[ 0] = 20'b11111111111111111111;
        map_two[ 1] = 20'b11110000000011111111;
        map_two[ 2] = 20'b00011101111010000011;
        map_two[ 3] = 20'b11011100011010111011;
        map_two[ 4] = 20'b11000101110000111011;
        map_two[ 5] = 20'b11110101110101100001;
        map_two[ 6] = 20'b11110101000101101101;
        map_two[ 7] = 20'b10000001011101101101;
        map_two[ 8] = 20'b10111011000010001101;
        map_two[ 9] = 20'b10111011011010111101;
        map_two[10] = 20'b10001011001010000101;
        map_two[11] = 20'b10100011101000111101;
        map_two[12] = 20'b10101111101111111101;
        map_two[13] = 20'b11100000000000011100;
        map_two[14] = 20'b11111111111111111111;
end

wire in_screen = (pix_x < 10'd640) && (pix_y < 10'd480);

wire [4:0] col = in_screen ? (pix_x >> 5) : 5'd0;
wire [3:0] row = in_screen ? (pix_y >> 5) : 4'd0;

wire in_bounds = (check_x <= 10'd608) && (check_y <= 10'd448);

wire [4:0] check_col = in_bounds ? (check_x >> 5) : 5'd0;
wire [3:0] check_row = in_bounds ? (check_y >> 5) : 4'd0;

always @(*) begin
    if (map_select == 1'b0) begin          // map_one
        wall_bit = in_screen ? map_one[row][5'd19-col] : 1'b0;
        can_move = in_bounds && !map_one[check_row][5'd19-check_col];
    end
    else begin                             // map_two
        wall_bit = in_screen ? map_two[row][5'd19-col] : 1'b0;
        can_move = in_bounds && !map_two[check_row][5'd19-check_col];
    end
end



endmodule