// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Primary design header
//
// This header should be included by all source files instantiating the design.
// The class here is then constructed to instantiate the design.
// See the Verilator manual for examples.

#ifndef _VDEVELOPMENTBOARD_H_
#define _VDEVELOPMENTBOARD_H_  // guard

#include "verilated.h"

//==========

class VDevelopmentBoard__Syms;

//----------

VL_MODULE(VDevelopmentBoard) {
  public:
    
    // PORTS
    // The application code writes and reads these signals to
    // propagate new values into/out from the Verilated model.
    VL_IN8(clk,0,0);
    VL_IN8(reset,0,0);
    VL_IN8(B2,0,0);
    VL_IN8(B3,0,0);
    VL_IN8(B4,0,0);
    VL_IN8(B5,0,0);
    VL_OUT8(h_sync,0,0);
    VL_OUT8(v_sync,0,0);
    VL_OUT8(led1,0,0);
    VL_OUT8(led2,0,0);
    VL_OUT8(led3,0,0);
    VL_OUT8(led4,0,0);
    VL_OUT8(led5,0,0);
    VL_OUT16(rgb,15,0);
    
    // LOCAL SIGNALS
    // Internals; generally not touched by application code
    // Anonymous structures to workaround compiler member-count bugs
    struct {
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__vga_clk;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__key_up;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__key_down;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__key_left;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__key_right;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_key_up__DOT__key_flag;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_key_up__DOT__key_flag_s0;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_key_up__DOT__key_flag_s1;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_key_down__DOT__key_flag;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_key_down__DOT__key_flag_s0;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_key_down__DOT__key_flag_s1;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_key_left__DOT__key_flag;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_key_left__DOT__key_flag_s0;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_key_left__DOT__key_flag_s1;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_key_right__DOT__key_flag;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_key_right__DOT__key_flag_s0;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_key_right__DOT__key_flag_s1;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_ctrl__DOT__pix_data_req;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__key_any;
        CData/*2:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__screen_state;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__map_on;
        CData/*2:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__obj_select;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__color_bit;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__can_move;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__wall_bit;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__diamond_bit;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__slime_bit;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__slime_caught;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__in_title;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__in_girl;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__in_boy;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__in_start;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__in_win;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__in_fail;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__in_restart;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__in_player;
        CData/*4:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__girl_row;
        CData/*4:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__girl_col;
        CData/*4:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__boy_row;
        CData/*4:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__boy_col;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_maze_maps__DOT__in_screen;
        CData/*4:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_maze_maps__DOT__col;
        CData/*3:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_maze_maps__DOT__row;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_maze_maps__DOT__in_bounds;
        CData/*4:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_maze_maps__DOT__check_col;
        CData/*3:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_maze_maps__DOT__check_row;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_item_collect__DOT__collected_D0;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_item_collect__DOT__collected_D1;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_item_collect__DOT__collected_D2;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_item_collect__DOT__draw_d0;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_item_collect__DOT__draw_d1;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_item_collect__DOT__draw_d2;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__range_chase;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__prefer_x;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__can_move_x;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__can_move_y;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__u_check_x__DOT__in_bounds;
        CData/*4:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__u_check_x__DOT__check_col;
        CData/*3:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__u_check_x__DOT__check_row;
        CData/*0:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__u_check_y__DOT__in_bounds;
        CData/*4:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__u_check_y__DOT__check_col;
        CData/*3:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__u_check_y__DOT__check_row;
        SData/*9:0*/ DevelopmentBoard__DOT__Top_inst__DOT__pix_x;
        SData/*9:0*/ DevelopmentBoard__DOT__Top_inst__DOT__pix_y;
    };
    struct {
        SData/*15:0*/ DevelopmentBoard__DOT__Top_inst__DOT__pix_data;
        SData/*9:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_ctrl__DOT__cnt_h;
        SData/*9:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_ctrl__DOT__cnt_v;
        SData/*9:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__player_x;
        SData/*9:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__player_y;
        SData/*9:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__check_x;
        SData/*9:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__check_y;
        SData/*9:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__slime_x;
        SData/*9:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__slime_y;
        SData/*9:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__dx;
        SData/*9:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__dy;
        SData/*9:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__check_x;
        SData/*9:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__check_y;
        IData/*19:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_key_up__DOT__cnt_20ms;
        IData/*19:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_key_down__DOT__cnt_20ms;
        IData/*19:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_key_left__DOT__cnt_20ms;
        IData/*19:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_key_right__DOT__cnt_20ms;
        IData/*22:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__cnt;
        IData/*31:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__ice_girl[32];
        IData/*31:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__fire_boy[32];
        WData/*431:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__MAZE_GAME[48][14];
        WData/*527:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__PRESS_ANY_KEY_TO_START[32][17];
        WData/*191:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__WIN[64][6];
        WData/*255:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__FAIL[64][8];
        WData/*575:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_game_fsm__DOT__PRESS_ANY_KEY_TO_RESTART[32][18];
        IData/*19:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_maze_maps__DOT__map_one[15];
        IData/*19:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_maze_maps__DOT__map_two[15];
        IData/*31:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_item_collect__DOT__diam[32];
        IData/*31:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__slime_rom[32];
        IData/*19:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__u_check_x__DOT__map_one[15];
        IData/*19:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__u_check_x__DOT__map_two[15];
        IData/*19:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__u_check_y__DOT__map_one[15];
        IData/*19:0*/ DevelopmentBoard__DOT__Top_inst__DOT__u_vga_pic__DOT__u_slime__DOT__u_check_y__DOT__map_two[15];
    };
    
    // LOCAL VARIABLES
    // Internals; generally not touched by application code
    CData/*3:0*/ __Vtableidx1;
    CData/*0:0*/ __VinpClk__TOP__DevelopmentBoard__DOT__Top_inst__DOT__vga_clk;
    CData/*0:0*/ __Vclklast__TOP__clk;
    CData/*0:0*/ __Vclklast__TOP__reset;
    CData/*0:0*/ __Vclklast__TOP____VinpClk__TOP__DevelopmentBoard__DOT__Top_inst__DOT__vga_clk;
    CData/*0:0*/ __Vchglast__TOP__DevelopmentBoard__DOT__Top_inst__DOT__vga_clk;
    static SData/*15:0*/ __Vtable1_DevelopmentBoard__DOT__Top_inst__DOT__pix_data[16];
    
    // INTERNAL VARIABLES
    // Internals; generally not touched by application code
    VDevelopmentBoard__Syms* __VlSymsp;  // Symbol table
    
    // CONSTRUCTORS
  private:
    VL_UNCOPYABLE(VDevelopmentBoard);  ///< Copying not allowed
  public:
    /// Construct the model; called by application code
    /// The special name  may be used to make a wrapper with a
    /// single model invisible with respect to DPI scope names.
    VDevelopmentBoard(const char* name = "TOP");
    /// Destroy the model; called (often implicitly) by application code
    ~VDevelopmentBoard();
    
    // API METHODS
    /// Evaluate the model.  Application must call when inputs change.
    void eval() { eval_step(); }
    /// Evaluate when calling multiple units/models per time step.
    void eval_step();
    /// Evaluate at end of a timestep for tracing, when using eval_step().
    /// Application must call after all eval() and before time changes.
    void eval_end_step() {}
    /// Simulation complete, run final blocks.  Application must call on completion.
    void final();
    
    // INTERNAL METHODS
  private:
    static void _eval_initial_loop(VDevelopmentBoard__Syms* __restrict vlSymsp);
  public:
    void __Vconfigure(VDevelopmentBoard__Syms* symsp, bool first);
  private:
    static QData _change_request(VDevelopmentBoard__Syms* __restrict vlSymsp);
    static QData _change_request_1(VDevelopmentBoard__Syms* __restrict vlSymsp);
    void _ctor_var_reset() VL_ATTR_COLD;
  public:
    static void _eval(VDevelopmentBoard__Syms* __restrict vlSymsp);
  private:
#ifdef VL_DEBUG
    void _eval_debug_assertions();
#endif  // VL_DEBUG
  public:
    static void _eval_initial(VDevelopmentBoard__Syms* __restrict vlSymsp) VL_ATTR_COLD;
    static void _eval_settle(VDevelopmentBoard__Syms* __restrict vlSymsp) VL_ATTR_COLD;
    static void _initial__TOP__1(VDevelopmentBoard__Syms* __restrict vlSymsp) VL_ATTR_COLD;
    static void _sequent__TOP__2(VDevelopmentBoard__Syms* __restrict vlSymsp);
    static void _sequent__TOP__4(VDevelopmentBoard__Syms* __restrict vlSymsp);
    static void _settle__TOP__3(VDevelopmentBoard__Syms* __restrict vlSymsp) VL_ATTR_COLD;
} VL_ATTR_ALIGNED(VL_CACHE_LINE_BYTES);

//----------


#endif  // guard
