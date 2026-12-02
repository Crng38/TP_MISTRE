// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Sun Oct 25 14:29:47 2026
// Host        : PC_de_Thomas running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top test_moteur_perso_pi_c_addsub_0_0 -prefix
//               test_moteur_perso_pi_c_addsub_0_0_ test_moteur_perso_pi_c_addsub_0_0_sim_netlist.v
// Design      : test_moteur_perso_pi_c_addsub_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "test_moteur_perso_pi_c_addsub_0_0,c_addsub_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_addsub_v12_0_14,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module test_moteur_perso_pi_c_addsub_0_0
   (A,
    B,
    CLK,
    S);
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [15:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [15:0]B;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF s_intf:c_out_intf:sinit_intf:sset_intf:bypass_intf:c_in_intf:add_intf:b_intf:a_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN test_moteur_perso_pi_clk_wiz_0_0_clk_out1, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:data:1.0 s_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME s_intf, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value data} bitwidth {attribs {resolve_type generated dependency bitwidth format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type generated dependency signed format bool minimum {} maximum {}} value TRUE}}}} DATA_WIDTH 16}" *) output [15:0]S;

  wire [15:0]A;
  wire [15:0]B;
  wire CLK;
  wire [15:0]S;
  wire NLW_U0_C_OUT_UNCONNECTED;

  (* C_AINIT_VAL = "0" *) 
  (* C_BORROW_LOW = "1" *) 
  (* C_CE_OVERRIDES_BYPASS = "1" *) 
  (* C_CE_OVERRIDES_SCLR = "0" *) 
  (* C_HAS_CE = "0" *) 
  (* C_HAS_SCLR = "0" *) 
  (* C_HAS_SINIT = "0" *) 
  (* C_HAS_SSET = "0" *) 
  (* C_IMPLEMENTATION = "0" *) 
  (* C_SCLR_OVERRIDES_SSET = "1" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "zynq" *) 
  (* c_a_type = "0" *) 
  (* c_a_width = "16" *) 
  (* c_add_mode = "1" *) 
  (* c_b_constant = "0" *) 
  (* c_b_type = "0" *) 
  (* c_b_value = "0000000000000000" *) 
  (* c_b_width = "16" *) 
  (* c_bypass_low = "0" *) 
  (* c_has_bypass = "0" *) 
  (* c_has_c_in = "0" *) 
  (* c_has_c_out = "0" *) 
  (* c_latency = "1" *) 
  (* c_out_width = "16" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  test_moteur_perso_pi_c_addsub_0_0_c_addsub_v12_0_14 U0
       (.A(A),
        .ADD(1'b1),
        .B(B),
        .BYPASS(1'b0),
        .CE(1'b1),
        .CLK(CLK),
        .C_IN(1'b0),
        .C_OUT(NLW_U0_C_OUT_UNCONNECTED),
        .S(S),
        .SCLR(1'b0),
        .SINIT(1'b0),
        .SSET(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2020.2"
`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="cds_rsa_key", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=64)
`pragma protect key_block
R+TTV2BAhe9Ek8IveLCAIK+vyB2qa4TorazWyGCbrxCKkVhTBvAD6RqPeP/JqtRuh2zDPzraR9rT
gUyNSWD83A==

`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
XM2mYTm+gCT0AhW4S5p7IlzH34WHm/fa2tLSENK5xQp44huwLBqk+dBcYbe4GM+6wqA3pzoUNE9T
SluI3P6DpsOt14ispiaJSciB+VdlU+Q0e63sKyfq++TGO3CTW5OhLIxojUbYrTbdY4WbGkk4yG0Y
qGwauBBx1uBueCA2GC4=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
M9U+BjMD5E96pT2zTDB1OSiHn8IS+G+aDNa3MIF/jeClLSPAOJwufjuzRcyAtwx0354Pb7AaFOwR
6CcoWPQM1dcUC6avyG/0PRrtZP/KpXS3/9PiWsaFHPYVLfqBMCUDoraXwfpfMxmOy8hD0iI6TtWc
j1xJUXVsbv+kqOeTUloYmwdRx/8cs46FvZfnFpiZXMFMsTsT9zvmCyNxiZefgFKT064BWsCkg2fa
W2IXperFJQzpE9mXVwGSjl6xDUp55esPyEPcDI4xy0T+q2KtBQj2Qn2DJRZ8DKAvjXNQmo/tbweh
l+RGgbFge035kxDZ/t5pFweR/SYowAMdG2yOwA==

`pragma protect key_keyowner="ATRENTA", key_keyname="ATR-SG-2015-RSA-3", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
absLoVdCG0/WeiZ9M4NtAUjz+XnLze4vahkoVw40DL65GHoB/ikdBh+LyLQ7V3LckxaJp7Ihe1ow
2yXZZfuygvynBc+n/CI1EDwjo64cUTgVLg6gqySahs3D5Xkp8kFBBxARQmdoErJqqhefej6SXrxx
13OxNfq4vRGx7YG4l2M61gUhVtUX9poQdq5dxitmrLXD1kpdnUsj/YIpVBaLv/TBn9G44WiyRNIK
ojx9q2JyYKiWBfcBh+fpJV9PudrBUPMu8kvWsRizFr+r8Ya09D3o9iJUZ6FWOBiFsidvZNgmp1u/
nv56cp+qpaTesLtwmKiZbrhQtq6YXQvzPpDQXQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
t2oJ825g01R4DfbjT3g+VDPmL9PAyVC2t8Ozl94Xb2xucD77bNiPcvutyZFkA0lqWfRMp8Z3kkTE
OOo/FpGS3c1SP04/jMKLZD9E7DL6iVBRfxa3itPHxsSD0RAP4yPHw3yCiIsmB0q25x8+so3h/QOv
DKZh98m5ku9UnG+pY6c=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
koDeaCPE+GNu9rMKu+nnX8UvNKbOa7mKCRwRUXCmZNo0yL7JuxnKQiStr89+6Ws9bOIbY8P6XKLC
WoSokcQl2MIZuh7gUJ+LQSPTB9HIkHPuGGPibAaiYY3e/6TBvv0+QG5gTvuf18Nz0UQyxRzNBFY7
2e0fNw+zoh4XJubbVaqqBBqTNyIM/naqx2G+DBhvJF/RlcpsJUe2eVt+uttis5ukRD1ndenp7rvA
+Ub6MDtoxunfFJsXEQ8QZkuZiT5XfcmJdkquGywSafJqKksYNJZpGleQnak/ePqKq8cYIbfpqOo1
MlqTFX2khe/WU/cqsW+5jXmRAgWueTOvg5hW2A==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
wZaMVki09KtetQFaQKbOEpc8bkgxHSc8zyuzh+dwZ44uN2hbx3K7ITnC8dDkn3EMZGwk7C0u4eBt
eru14n5jQ1LfuUg4cKuwRNAgFxc7GaymqPYSRK9OQZHWZ+w6Alh4X9YWb6UVcsv4sCJA8YT9QeZ2
8PJYA3L+OY2t8Dcx3JcdLeVgMWDrP/zfpXyfMdPpwgBSSCqJHFsYdlG06onoQq2DDJ/SpC0W2oHU
JJAOTss7Cf3giWx2XTrorU5k4KbClTaEv4QAsogatkMf+oa9OfJQg5b7OUNbNqSzTV2IvRXtKIBC
N3mFkAtau93JXZzbow8bF+Y708RmUyIR5AX9og==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2020_08", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
gidhQdKtgCKZpycO58SKONz/x64JxoYiDvm7CY7FhAgR8N3zqVR49qh/d9ImLGjAjXhz9ISSvhiE
1TpzIsqbVIoSEHhHCsw8fW3eNfjSKG9+5c0qMghoZBwnf9txWcso6wczPV8wSYfFgOnId+/H4w2u
MtSdrp2j2HeGCN7hmduXDeRIcLF+ekxNNZVk0wscD3yxYdFDWscebLgM1N+Cx8uwWvloVVe1fNSl
IBecuxue/tBnCdqw10D1fC8gGorhdNUhO2bTYqZL/+voIIAXkux7Z0BGx6B2uSJYuZ0j2LS23yyk
r0QDrL3YOpbEPBbFhTy9LQz59rkITBRhVeBqVg==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Lv7TtlI9EkMH+4ifu40NSGcF5VLP+fQr0uBXzvHjgpvggoEPEBlbTyXFtewlIbLNuHO4GjqSxFa3
oGjcKGgjJ4JKEHh9NZ/42sDCCnN1TS1zrfhPhpg3aJ3aGsOq5GxB6oAuNGvsTC7HgKk9lvgZfAiC
9ubfhd8fCUCrbS2jYuGLkpNxtwRxEbxLfMa6l2yusSJt8g6sfH0aGGBJWZjKnUZ1SyA1DmzZW3ox
o1AE17uwesEX5+JGPaqlsN+jLpbHhpv24GF4NS806LjJrXOO9qXbZScc78Z/R2xMBhLYAC0AHR8o
o8hlz9kYq3NSGSCdEMOcxNjVxDMYBrdZ+Lc+ag==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 2624)
`pragma protect data_block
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
q9M=
`pragma protect end_protected
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2020.2"
`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="cds_rsa_key", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=64)
`pragma protect key_block
R+TTV2BAhe9Ek8IveLCAIK+vyB2qa4TorazWyGCbrxCKkVhTBvAD6RqPeP/JqtRuh2zDPzraR9rT
gUyNSWD83A==

`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
XM2mYTm+gCT0AhW4S5p7IlzH34WHm/fa2tLSENK5xQp44huwLBqk+dBcYbe4GM+6wqA3pzoUNE9T
SluI3P6DpsOt14ispiaJSciB+VdlU+Q0e63sKyfq++TGO3CTW5OhLIxojUbYrTbdY4WbGkk4yG0Y
qGwauBBx1uBueCA2GC4=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
M9U+BjMD5E96pT2zTDB1OSiHn8IS+G+aDNa3MIF/jeClLSPAOJwufjuzRcyAtwx0354Pb7AaFOwR
6CcoWPQM1dcUC6avyG/0PRrtZP/KpXS3/9PiWsaFHPYVLfqBMCUDoraXwfpfMxmOy8hD0iI6TtWc
j1xJUXVsbv+kqOeTUloYmwdRx/8cs46FvZfnFpiZXMFMsTsT9zvmCyNxiZefgFKT064BWsCkg2fa
W2IXperFJQzpE9mXVwGSjl6xDUp55esPyEPcDI4xy0T+q2KtBQj2Qn2DJRZ8DKAvjXNQmo/tbweh
l+RGgbFge035kxDZ/t5pFweR/SYowAMdG2yOwA==

`pragma protect key_keyowner="ATRENTA", key_keyname="ATR-SG-2015-RSA-3", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
absLoVdCG0/WeiZ9M4NtAUjz+XnLze4vahkoVw40DL65GHoB/ikdBh+LyLQ7V3LckxaJp7Ihe1ow
2yXZZfuygvynBc+n/CI1EDwjo64cUTgVLg6gqySahs3D5Xkp8kFBBxARQmdoErJqqhefej6SXrxx
13OxNfq4vRGx7YG4l2M61gUhVtUX9poQdq5dxitmrLXD1kpdnUsj/YIpVBaLv/TBn9G44WiyRNIK
ojx9q2JyYKiWBfcBh+fpJV9PudrBUPMu8kvWsRizFr+r8Ya09D3o9iJUZ6FWOBiFsidvZNgmp1u/
nv56cp+qpaTesLtwmKiZbrhQtq6YXQvzPpDQXQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
t2oJ825g01R4DfbjT3g+VDPmL9PAyVC2t8Ozl94Xb2xucD77bNiPcvutyZFkA0lqWfRMp8Z3kkTE
OOo/FpGS3c1SP04/jMKLZD9E7DL6iVBRfxa3itPHxsSD0RAP4yPHw3yCiIsmB0q25x8+so3h/QOv
DKZh98m5ku9UnG+pY6c=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
koDeaCPE+GNu9rMKu+nnX8UvNKbOa7mKCRwRUXCmZNo0yL7JuxnKQiStr89+6Ws9bOIbY8P6XKLC
WoSokcQl2MIZuh7gUJ+LQSPTB9HIkHPuGGPibAaiYY3e/6TBvv0+QG5gTvuf18Nz0UQyxRzNBFY7
2e0fNw+zoh4XJubbVaqqBBqTNyIM/naqx2G+DBhvJF/RlcpsJUe2eVt+uttis5ukRD1ndenp7rvA
+Ub6MDtoxunfFJsXEQ8QZkuZiT5XfcmJdkquGywSafJqKksYNJZpGleQnak/ePqKq8cYIbfpqOo1
MlqTFX2khe/WU/cqsW+5jXmRAgWueTOvg5hW2A==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
wZaMVki09KtetQFaQKbOEpc8bkgxHSc8zyuzh+dwZ44uN2hbx3K7ITnC8dDkn3EMZGwk7C0u4eBt
eru14n5jQ1LfuUg4cKuwRNAgFxc7GaymqPYSRK9OQZHWZ+w6Alh4X9YWb6UVcsv4sCJA8YT9QeZ2
8PJYA3L+OY2t8Dcx3JcdLeVgMWDrP/zfpXyfMdPpwgBSSCqJHFsYdlG06onoQq2DDJ/SpC0W2oHU
JJAOTss7Cf3giWx2XTrorU5k4KbClTaEv4QAsogatkMf+oa9OfJQg5b7OUNbNqSzTV2IvRXtKIBC
N3mFkAtau93JXZzbow8bF+Y708RmUyIR5AX9og==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2020_08", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
gidhQdKtgCKZpycO58SKONz/x64JxoYiDvm7CY7FhAgR8N3zqVR49qh/d9ImLGjAjXhz9ISSvhiE
1TpzIsqbVIoSEHhHCsw8fW3eNfjSKG9+5c0qMghoZBwnf9txWcso6wczPV8wSYfFgOnId+/H4w2u
MtSdrp2j2HeGCN7hmduXDeRIcLF+ekxNNZVk0wscD3yxYdFDWscebLgM1N+Cx8uwWvloVVe1fNSl
IBecuxue/tBnCdqw10D1fC8gGorhdNUhO2bTYqZL/+voIIAXkux7Z0BGx6B2uSJYuZ0j2LS23yyk
r0QDrL3YOpbEPBbFhTy9LQz59rkITBRhVeBqVg==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Lv7TtlI9EkMH+4ifu40NSGcF5VLP+fQr0uBXzvHjgpvggoEPEBlbTyXFtewlIbLNuHO4GjqSxFa3
oGjcKGgjJ4JKEHh9NZ/42sDCCnN1TS1zrfhPhpg3aJ3aGsOq5GxB6oAuNGvsTC7HgKk9lvgZfAiC
9ubfhd8fCUCrbS2jYuGLkpNxtwRxEbxLfMa6l2yusSJt8g6sfH0aGGBJWZjKnUZ1SyA1DmzZW3ox
o1AE17uwesEX5+JGPaqlsN+jLpbHhpv24GF4NS806LjJrXOO9qXbZScc78Z/R2xMBhLYAC0AHR8o
o8hlz9kYq3NSGSCdEMOcxNjVxDMYBrdZ+Lc+ag==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
YwTG78MdFogAIrlRUMH5e6DUz0x69LtqtEdj79tFSHoObsEnSJ5jJD9F9S4ZUlx20BjfbVmRb08Q
GS76Ld78NicQzbbSSn9vfTO1lahAU/d+mYkoA/fxjQONJY89fkc3jwJdJNgppwYQM13n6NNw86gB
EFsB1abRB7Qy+nsL3+pTpF9lHXBJlcfN+ObsV9E69tvdlUVD7VzajWC2uahYd08hXYRVFwa/5QXW
t8rlUXS3brE9tHCbF4RFOyuqPpwRXk76Iw6L3oxPTCpKgXW/vkFuhy1ryvasmz3JBZHzDgY+ISnd
RUJdAqjAPGQQ5ySlsfz2EQmyaZR0L/QZIlgThw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
NiD8J+I5Q6s1AMkzLrd65ARgP50SYC3zYgy1RUtcOr7BgCPQyV19ulC+WrjXgjC7B4hUaNqL6kqB
bPrFbmO/c7VLYotGBxTyO7KjIHRFtyjh+IxRPZx9AN0xBZQbTOLgfVxnH/p9pPJMUwfybxgbFpqI
wxeZWeUcQGkUdDZNbYKl8cM/Si6yPSBLznX8R9Eip/9ZTOhr6rQGq2OXAf4MB6PdNjXAMxwZM1Mq
ln6xtGnagV0PuoALJ5/AF1qPWW77KmqETs0WDr//9aoY4633eOFh+W4KoOnhpPilTNSmb6Kx2Lvb
A/JWI3YpqIsKhcnNoeEfHp2eDmAflndyHqAWvw==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 12384)
`pragma protect data_block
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
+Y6TyD9SJXuGm2J9sLit
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
