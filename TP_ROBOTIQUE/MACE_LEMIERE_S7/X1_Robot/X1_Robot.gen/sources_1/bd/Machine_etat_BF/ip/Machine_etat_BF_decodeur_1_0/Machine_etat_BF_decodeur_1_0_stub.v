// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Wed Nov  4 09:53:47 2026
// Host        : PC_de_Thomas running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/Thomas/Desktop/TP_MISTRE/TP_ROBOTIQUE/MACE_LEMIERE_S7/X1_Robot/X1_Robot.gen/sources_1/bd/Machine_etat_BF/ip/Machine_etat_BF_decodeur_1_0/Machine_etat_BF_decodeur_1_0_stub.v
// Design      : Machine_etat_BF_decodeur_1_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "decodeur,Vivado 2020.2" *)
module Machine_etat_BF_decodeur_1_0(encodeur_in_a, encodeur_in_b, reset, vitesse, 
  clk_125MHz)
/* synthesis syn_black_box black_box_pad_pin="encodeur_in_a,encodeur_in_b,reset,vitesse[15:0],clk_125MHz" */;
  input encodeur_in_a;
  input encodeur_in_b;
  input reset;
  output [15:0]vitesse;
  input clk_125MHz;
endmodule
