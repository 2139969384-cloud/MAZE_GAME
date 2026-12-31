`timescale 1ns / 1ns

module player_ctrl(
    input  wire        vga_clk,
    input  wire        sys_rst_n,
    input  wire [2:0]  screen_state,
    input  wire        map_on,
    input  wire        key_up,
    input  wire        key_down,
    input  wire        key_left,
    input  wire        key_right,
    input  wire        can_move,
    output reg  [9:0] player_x,
    output reg  [9:0] player_y,
    output reg [9:0] check_x,
    output reg [9:0] check_y
);

localparam BEGIN = 3'd0;
localparam MAP1 = 3'd1;
localparam MAP2 = 3'd2;
localparam WIN = 3'd3;
localparam FAIL= 3'd4;

localparam PLAYER_MAP1_START_X = 16'd0;
localparam PLAYER_MAP1_START_Y = 16'd384;
localparam PLAYER_MAP2_START_X = 16'd0;
localparam PLAYER_MAP2_START_Y = 16'd64;

always @(*) begin
    check_x = player_x;
    check_y = player_y;

    if (key_up)         check_y = player_y - 16'd32;
    else if (key_down)  check_y = player_y + 16'd32;
    else if (key_left)  check_x = player_x - 16'd32;
    else if (key_right) check_x = player_x + 16'd32;
end

//map change --> start position of player changes
// a reg can only be assigned in one always block
always @(posedge vga_clk or negedge sys_rst_n) begin
    if (!sys_rst_n) begin
        player_x <= PLAYER_MAP1_START_X;
        player_y <= PLAYER_MAP1_START_Y;
    end
    else if (map_on) begin
        if (screen_state == MAP2) begin
            player_x <= PLAYER_MAP2_START_X;
            player_y <= PLAYER_MAP2_START_Y;
        end
        else begin
            player_x <= PLAYER_MAP1_START_X;
            player_y <= PLAYER_MAP1_START_Y;
        end
    end

    else if (((screen_state == MAP1) || (screen_state == MAP2)) && can_move) begin
        player_x <= check_x;
        player_y <= check_y;
    end
end


endmodule