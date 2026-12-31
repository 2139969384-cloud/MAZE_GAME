// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See VDevelopmentBoard.h for the primary calling header

#include "VDevelopmentBoard.h"
#include "VDevelopmentBoard__Syms.h"

void VDevelopmentBoard::_eval_initial(VDevelopmentBoard__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    VDevelopmentBoard::_eval_initial\n"); );
    VDevelopmentBoard* const __restrict vlTOPp VL_ATTR_UNUSED = vlSymsp->TOPp;
    // Body
    vlTOPp->_initial__TOP__1(vlSymsp);
    vlTOPp->__Vclklast__TOP__clk = vlTOPp->clk;
    vlTOPp->__Vclklast__TOP__reset = vlTOPp->reset;
    vlTOPp->__Vclklast__TOP____VinpClk__TOP__DevelopmentBoard__DOT__Top_inst__DOT__vga_clk 
        = vlTOPp->__VinpClk__TOP__DevelopmentBoard__DOT__Top_inst__DOT__vga_clk;
}

void VDevelopmentBoard::final() {
    VL_DEBUG_IF(VL_DBG_MSGF("+    VDevelopmentBoard::final\n"); );
    // Variables
    VDevelopmentBoard__Syms* __restrict vlSymsp = this->__VlSymsp;
    VDevelopmentBoard* const __restrict vlTOPp VL_ATTR_UNUSED = vlSymsp->TOPp;
}

void VDevelopmentBoard::_eval_settle(VDevelopmentBoard__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    VDevelopmentBoard::_eval_settle\n"); );
    VDevelopmentBoard* const __restrict vlTOPp VL_ATTR_UNUSED = vlSymsp->TOPp;
    // Body
    vlTOPp->_settle__TOP__3(vlSymsp);
}

void VDevelopmentBoard::_ctor_var_reset() {
    VL_DEBUG_IF(VL_DBG_MSGF("+    VDevelopmentBoard::_ctor_var_reset\n"); );
    // Body
    clk = VL_RAND_RESET_I(1);
    reset = VL_RAND_RESET_I(1);
    B2 = VL_RAND_RESET_I(1);
    B3 = VL_RAND_RESET_I(1);
    B4 = VL_RAND_RESET_I(1);
    B5 = VL_RAND_RESET_I(1);
    h_sync = VL_RAND_RESET_I(1);
    v_sync = VL_RAND_RESET_I(1);
    rgb = VL_RAND_RESET_I(16);
    led1 = VL_RAND_RESET_I(1);
    led2 = VL_RAND_RESET_I(1);
    led3 = VL_RAND_RESET_I(1);
    led4 = VL_RAND_RESET_I(1);
    led5 = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__vga_clk = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__pix_x = VL_RAND_RESET_I(10);
    DevelopmentBoard__DOT__Top_inst__DOT__pix_y = VL_RAND_RESET_I(10);
    DevelopmentBoard__DOT__Top_inst__DOT__pix_data = VL_RAND_RESET_I(16);
    DevelopmentBoard__DOT__Top_inst__DOT__key_up = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__key_down = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__key_left = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__key_right = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_key_up__DOT__cnt_20ms = VL_RAND_RESET_I(20);
    DevelopmentBoard__DOT__Top_inst__DOT__u_key_up__DOT__key_flag = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_key_up__DOT__key_flag_s0 = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_key_up__DOT__key_flag_s1 = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_key_down__DOT__cnt_20ms = VL_RAND_RESET_I(20);
    DevelopmentBoard__DOT__Top_inst__DOT__u_key_down__DOT__key_flag = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_key_down__DOT__key_flag_s0 = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_key_down__DOT__key_flag_s1 = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_key_left__DOT__cnt_20ms = VL_RAND_RESET_I(20);
    DevelopmentBoard__DOT__Top_inst__DOT__u_key_left__DOT__key_flag = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_key_left__DOT__key_flag_s0 = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_key_left__DOT__key_flag_s1 = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_key_right__DOT__cnt_20ms = VL_RAND_RESET_I(20);
    DevelopmentBoard__DOT__Top_inst__DOT__u_key_right__DOT__key_flag = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_key_right__DOT__key_flag_s0 = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_key_right__DOT__key_flag_s1 = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_ctrl__DOT__cnt_h = VL_RAND_RESET_I(10);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_ctrl__DOT__cnt_v = VL_RAND_RESET_I(10);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_ctrl__DOT__pix_data_req = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__key_any = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__screen_state = VL_RAND_RESET_I(3);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__map_on = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__obj_select = VL_RAND_RESET_I(3);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__color_bit = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__player_x = VL_RAND_RESET_I(10);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__player_y = VL_RAND_RESET_I(10);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__check_x = VL_RAND_RESET_I(10);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__check_y = VL_RAND_RESET_I(10);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__can_move = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__wall_bit = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__diamond_bit = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__slime_bit = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__slime_caught = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__in_title = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__in_girl = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__in_boy = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__in_start = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__in_win = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__in_fail = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__in_restart = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__in_player = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__girl_row = VL_RAND_RESET_I(5);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__girl_col = VL_RAND_RESET_I(5);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__boy_row = VL_RAND_RESET_I(5);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__boy_col = VL_RAND_RESET_I(5);
    { int __Vi0=0; for (; __Vi0<32; ++__Vi0) {
            DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__ice_girl[__Vi0] = VL_RAND_RESET_I(32);
    }}
    { int __Vi0=0; for (; __Vi0<32; ++__Vi0) {
            DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__fire_boy[__Vi0] = VL_RAND_RESET_I(32);
    }}
    { int __Vi0=0; for (; __Vi0<48; ++__Vi0) {
            VL_RAND_RESET_W(432, DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__MAZE_GAME[__Vi0]);
    }}
    { int __Vi0=0; for (; __Vi0<32; ++__Vi0) {
            VL_RAND_RESET_W(528, DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__PRESS_ANY_KEY_TO_START[__Vi0]);
    }}
    { int __Vi0=0; for (; __Vi0<64; ++__Vi0) {
            VL_RAND_RESET_W(192, DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__WIN[__Vi0]);
    }}
    { int __Vi0=0; for (; __Vi0<64; ++__Vi0) {
            VL_RAND_RESET_W(256, DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__FAIL[__Vi0]);
    }}
    { int __Vi0=0; for (; __Vi0<32; ++__Vi0) {
            VL_RAND_RESET_W(576, DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__PRESS_ANY_KEY_TO_RESTART[__Vi0]);
    }}
    { int __Vi0=0; for (; __Vi0<15; ++__Vi0) {
            DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_maze_maps__DOT__map_one[__Vi0] = VL_RAND_RESET_I(20);
    }}
    { int __Vi0=0; for (; __Vi0<15; ++__Vi0) {
            DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_maze_maps__DOT__map_two[__Vi0] = VL_RAND_RESET_I(20);
    }}
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_maze_maps__DOT__in_screen = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_maze_maps__DOT__col = VL_RAND_RESET_I(5);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_maze_maps__DOT__row = VL_RAND_RESET_I(4);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_maze_maps__DOT__in_bounds = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_maze_maps__DOT__check_col = VL_RAND_RESET_I(5);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_maze_maps__DOT__check_row = VL_RAND_RESET_I(4);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_item_collect__DOT__collected_D0 = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_item_collect__DOT__collected_D1 = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_item_collect__DOT__collected_D2 = VL_RAND_RESET_I(1);
    { int __Vi0=0; for (; __Vi0<32; ++__Vi0) {
            DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_item_collect__DOT__diam[__Vi0] = VL_RAND_RESET_I(32);
    }}
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_item_collect__DOT__draw_d0 = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_item_collect__DOT__draw_d1 = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_item_collect__DOT__draw_d2 = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__slime_x = VL_RAND_RESET_I(10);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__slime_y = VL_RAND_RESET_I(10);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__cnt = VL_RAND_RESET_I(23);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__dx = VL_RAND_RESET_I(10);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__dy = VL_RAND_RESET_I(10);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__range_chase = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__prefer_x = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__check_x = VL_RAND_RESET_I(10);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__check_y = VL_RAND_RESET_I(10);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__can_move_x = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__can_move_y = VL_RAND_RESET_I(1);
    { int __Vi0=0; for (; __Vi0<32; ++__Vi0) {
            DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__slime_rom[__Vi0] = VL_RAND_RESET_I(32);
    }}
    { int __Vi0=0; for (; __Vi0<15; ++__Vi0) {
            DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__u_check_x__DOT__map_one[__Vi0] = VL_RAND_RESET_I(20);
    }}
    { int __Vi0=0; for (; __Vi0<15; ++__Vi0) {
            DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__u_check_x__DOT__map_two[__Vi0] = VL_RAND_RESET_I(20);
    }}
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__u_check_x__DOT__in_bounds = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__u_check_x__DOT__check_col = VL_RAND_RESET_I(5);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__u_check_x__DOT__check_row = VL_RAND_RESET_I(4);
    { int __Vi0=0; for (; __Vi0<15; ++__Vi0) {
            DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__u_check_y__DOT__map_one[__Vi0] = VL_RAND_RESET_I(20);
    }}
    { int __Vi0=0; for (; __Vi0<15; ++__Vi0) {
            DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__u_check_y__DOT__map_two[__Vi0] = VL_RAND_RESET_I(20);
    }}
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__u_check_y__DOT__in_bounds = VL_RAND_RESET_I(1);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__u_check_y__DOT__check_col = VL_RAND_RESET_I(5);
    DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__u_check_y__DOT__check_row = VL_RAND_RESET_I(4);
    __Vtableidx1 = 0;
    __Vtable1_DevelopmentBoard__DOT__Top_inst__DOT__pix_data[0] = 0U;
    __Vtable1_DevelopmentBoard__DOT__Top_inst__DOT__pix_data[1] = 0xffffU;
    __Vtable1_DevelopmentBoard__DOT__Top_inst__DOT__pix_data[2] = 0U;
    __Vtable1_DevelopmentBoard__DOT__Top_inst__DOT__pix_data[3] = 0xffffU;
    __Vtable1_DevelopmentBoard__DOT__Top_inst__DOT__pix_data[4] = 0U;
    __Vtable1_DevelopmentBoard__DOT__Top_inst__DOT__pix_data[5] = 0xa7ffU;
    __Vtable1_DevelopmentBoard__DOT__Top_inst__DOT__pix_data[6] = 0U;
    __Vtable1_DevelopmentBoard__DOT__Top_inst__DOT__pix_data[7] = 0xf800U;
    __Vtable1_DevelopmentBoard__DOT__Top_inst__DOT__pix_data[8] = 0U;
    __Vtable1_DevelopmentBoard__DOT__Top_inst__DOT__pix_data[9] = 0xf800U;
    __Vtable1_DevelopmentBoard__DOT__Top_inst__DOT__pix_data[10] = 0U;
    __Vtable1_DevelopmentBoard__DOT__Top_inst__DOT__pix_data[11] = 0xb7e0U;
    __Vtable1_DevelopmentBoard__DOT__Top_inst__DOT__pix_data[12] = 0U;
    __Vtable1_DevelopmentBoard__DOT__Top_inst__DOT__pix_data[13] = 0U;
    __Vtable1_DevelopmentBoard__DOT__Top_inst__DOT__pix_data[14] = 0U;
    __Vtable1_DevelopmentBoard__DOT__Top_inst__DOT__pix_data[15] = 0U;
    __VinpClk__TOP__DevelopmentBoard__DOT__Top_inst__DOT__vga_clk = VL_RAND_RESET_I(1);
    __Vchglast__TOP__DevelopmentBoard__DOT__Top_inst__DOT__vga_clk = VL_RAND_RESET_I(1);
}
