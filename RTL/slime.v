`timescale 1ns / 1ns

module slime #(
    parameter [22:0] CNT_MAX = 23'd6249999 //2^23 = 8388608  (0.25s)
)
(
    input  wire       vga_clk,
    input  wire       sys_rst_n,
    input  wire [2:0] screen_state,
    input  wire       map_on,
    input  wire [9:0] player_x,
    input  wire [9:0] player_y,
    input  wire [9:0] pix_x,
    input  wire [9:0] pix_y,
    output wire       slime_bit, 
    output wire       slime_caught
);

localparam [2:0] MAP2 = 2'd2;

localparam [15:0] SLIME_START_X = 16'd448;
localparam [15:0] SLIME_START_Y = 16'd416;


reg [9:0] slime_x; // real pix
reg [9:0] slime_y;
reg [22:0] cnt;

always @(posedge vga_clk or negedge sys_rst_n) begin
    if (!sys_rst_n)
        cnt <= 23'd0;
    else if (map_on || (screen_state != MAP2))
        cnt <= 23'd0;
    else if (cnt == CNT_MAX)
        cnt <= 23'd0;
    else
        cnt <= cnt + 1'b1;
    end

// real distance
wire [9:0] dx = (player_x >= slime_x) ? (player_x - slime_x) : (slime_x - player_x);
wire [9:0] dy = (player_y >= slime_y) ? (player_y - slime_y) : (slime_y - player_y);

// zoom out distance (/32)
wire [4:0] dx_zoom_out = dx >> 5;
wire [4:0] dy_zoom_out = dy >> 5;

wire range_chase = (dx_zoom_out <= 19) && (dy_zoom_out <= 14); // range_chase == 1 then chase --> chase or not

wire go_right = (player_x >= slime_x); // 1 go right; 0 go left
wire go_down  = (player_y >= slime_y);

wire prefer_x = (dx >= dy); // 1 == move on x axis; 0 == move on y axis

wire [9:0] check_x = go_right ? (slime_x + 16'd32) : (slime_x - 16'd32); 
wire [9:0] check_y = go_down ? (slime_y + 16'd32) : (slime_y - 16'd32);

wire can_x, can_y; // make sure the slime can not go through the wall
wire null1; 
wire null2;
maze_maps u_check_x(
    .pix_x (10'b0),
    .pix_y (10'b0),
    .check_x (check_x),
    .check_y (slime_y), // only check x
    .map_select (1'b1),
    .wall_bit(null1),
    .can_move (can_x)
);

maze_maps u_check_y(
    .pix_x (10'b0),
    .pix_y (10'b0),
    .check_x (slime_x), // only check y
    .check_y (check_y),
    .map_select (1'b1),
    .wall_bit(null2),
    .can_move (can_y)
);

wire can_move_x = range_chase && (player_x != slime_x) && can_x;
wire can_move_y = range_chase && (player_y != slime_y) && can_y;

always @(posedge vga_clk or negedge sys_rst_n) begin
    if (!sys_rst_n) begin
        slime_x <= SLIME_START_X;
        slime_y <= SLIME_START_Y;
    end
    else if (map_on) begin
        slime_x <= SLIME_START_X;
        slime_y <= SLIME_START_Y;
    end
    else if ((screen_state == MAP2) && (cnt == CNT_MAX)) begin
        if (prefer_x) begin
            if (can_move_x)
                slime_x <= check_x;
            else if (can_move_y)
                slime_y <= check_y;
            else begin
               slime_x <= slime_x + 1'b0;
               slime_y <= slime_y + 1'b0;
            end
        end
        else begin
            if (can_move_y)
                slime_y <= check_y;
            else if (can_move_x)
                slime_x <= check_x;
            else begin
               slime_x <= slime_x + 1'b0;
               slime_y <= slime_y + 1'b0;
            end
        end
    end
end
   
assign slime_caught = (screen_state == MAP2) && (slime_x == player_x) && (slime_y == player_y);

reg [31:0] slime_rom [0:31];

    initial begin
        slime_rom[0]  = 32'b11111111111111111111111111111111;
        slime_rom[1]  = 32'b11111111111111111111111111111111;
        slime_rom[2]  = 32'b11111111111111111111111111111111;
        slime_rom[3]  = 32'b11111111111111111111111111111111;
        slime_rom[4]  = 32'b11111111111111111111111111111111;
        slime_rom[5]  = 32'b11111111111111111111111111111111;
        slime_rom[6]  = 32'b11111111111111111111111111111111;
        slime_rom[7]  = 32'b11111111111111111111111111111111;
        slime_rom[8]  = 32'b11111111111111111111111111111111;
        slime_rom[9]  = 32'b11110000000011111111000000001111;
        slime_rom[10] = 32'b11110000000011111111000000001111;
        slime_rom[11] = 32'b11110000000011111111000000001111;
        slime_rom[12] = 32'b11110000000011111111000000001111;
        slime_rom[13] = 32'b11110000000011111111000000001111;
        slime_rom[14] = 32'b11110000000011111111000000001111;
        slime_rom[15] = 32'b11110000000011111111000000001111;
        slime_rom[16] = 32'b11110000000011111111000000001111;
        slime_rom[17] = 32'b11111111111111111111111111111111;
        slime_rom[18] = 32'b11111111111111111111111111111111;
        slime_rom[19] = 32'b11111111111111111111111111111111;
        slime_rom[20] = 32'b11111111111111111111111111111111;
        slime_rom[21] = 32'b11111111111111111111111111111111;
        slime_rom[22] = 32'b11111111111111111000011111111111;
        slime_rom[23] = 32'b11111111111111111000011111111111;
        slime_rom[24] = 32'b11111111111111111000011111111111;
        slime_rom[25] = 32'b11111111111111111000011111111111;
        slime_rom[26] = 32'b11111111111111111111111111111111;
        slime_rom[27] = 32'b11111111111111111111111111111111;
        slime_rom[28] = 32'b11111111111111111111111111111111;
        slime_rom[29] = 32'b11111111111111111111111111111111;
        slime_rom[30] = 32'b11111111111111111111111111111111;
        slime_rom[31] = 32'b11111111111111111111111111111111;
    end

wire [4:0] slime_col = (pix_x - slime_x) ;
wire [4:0] slime_row = (pix_y - slime_y) ;

assign in_slime = (screen_state == MAP2) && (pix_x >= slime_x) && (pix_x <  slime_x + 10'd32) && (pix_y >= slime_y) && (pix_y <  slime_y + 10'd32);

assign slime_bit = in_slime && slime_rom[slime_row][5'd31 - slime_col];

endmodule
