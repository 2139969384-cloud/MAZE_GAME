`timescale 1ns / 1ns

module maze_maps_tb();

reg [9:0] pix_x;
reg [9:0] pix_y;
reg [9:0] check_x;
reg [9:0] check_y;
reg map_select;
wire wall_bit;
wire can_move;

maze_maps u_maze_maps (
    .pix_x(pix_x),
    .pix_y(pix_y),
    .check_x(check_x),
    .check_y(check_y),
    .map_select(map_select),
    .wall_bit(wall_bit),
    .can_move(can_move)
);

initial begin
    $dumpfile("maze_maps_tb.vcd");
    $dumpvars(0, maze_maps_tb);
end

initial begin
    map_select = 1'b0; // map_one
    pix_x = 10'd0; pix_y = 10'd0;
    check_x = 10'd0; check_y = 10'd0;
    #10;

    // drawing path: scan a few tiles of map 1
    pix_x = 16; pix_y = 16;   #10; // first row is all wall
    pix_x = 16; pix_y = 400;  #10;
    pix_x = 32 + 14; pix_y = 384 + 14; #10;
    pix_x = 640; pix_y = 0;   #10; // outside -> wall_bit=0

    // movement path: can_move is the inverted map bit
    check_x = 16;  check_y = 400; #10; // inside a path tile
    check_x = 16;  check_y = 16;  #10; // border wall
    check_x = 640; check_y = 0;   #10; // out of bounds

    // map 2 shares the same address logic
    map_select = 1'b1;
    pix_x = 16; pix_y = 16;   #10;
    check_x = 16; check_y = 400; #10;
    #20;
    $finish;
end

endmodule
