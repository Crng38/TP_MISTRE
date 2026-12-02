// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Fri Nov 27 14:50:56 2026
// Host        : PC_de_Thomas running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/Thomas/Desktop/TP_MISTRE/TP_FPGA/TP2/FIR5_Timings_ILA/FIR5_Timings_ILA/FIR5_Timings_ILA.gen/sources_1/bd/design_1/ip/design_1_FIR5_Mult_0_0/design_1_FIR5_Mult_0_0_stub.v
// Design      : design_1_FIR5_Mult_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "FIR5_Mult,Vivado 2020.2" *)
module design_1_FIR5_Mult_0_0(clk, x, M0, M1, M2, M3, M4, x4_out)
/* synthesis syn_black_box black_box_pad_pin="clk,x[15:0],M0[31:0],M1[31:0],M2[31:0],M3[31:0],M4[31:0],x4_out[15:0]" */;
  input clk;
  input [15:0]x;
  output [31:0]M0;
  output [31:0]M1;
  output [31:0]M2;
  output [31:0]M3;
  output [31:0]M4;
  output [15:0]x4_out;
endmodule
