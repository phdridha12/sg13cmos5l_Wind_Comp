# 14_post_layout_pex_verification

**Post-Layout PEX Full Re-Simulation**

| Field | Value |
| :--- | :--- |
| **Project** | `pre_layout` |
| **Target Block** | `wind_comp` (TOP) |
| **Target Netlist** | `Schematic (wind_comp_tb)` |
| **Suite** | Proposal |
| **PDK Corner / Conditions** | `mos_tt` |
| **Hardcopy Target** | `@name\\.svg` |
| **Data Export** | `write` |
| **Overall Status** | `FAIL` *(tPD > 20 ns target; Pre-Layout Baseline Executed)* |

## 1. Measured Results Metrics

| Parameter | Target Spec | Measured Value | Unit | Status |
| :--- | :--- | :--- | :-: | :-: |
| `tplh_pex / tphl_pex` | ≤ 20 | **582.24 / 754.51** | ns | FAIL |
| `tr_pex / tf_pex` | ≤ 3.0 | **0.406 / 0.433** | ns | PASS |
| `vth_l_pex / vth_h_pex` | 0.30 / 0.90 V | **0.301 / 0.899** | V | PASS |
| `pstat_pex` | ≤ 30 | **12.95** | µW | PASS |

> **Audit Note:** Pre-Layout baseline execution of Testbench #14. Earlier auto-parsed values in this table were corrected from the ngspice log below (`tplh_pex = 5.82240e-07 s`, `tphl_pex = 7.54508e-07 s`, `tr_pex = 4.05791e-10 s`, `tf_pex = 4.32784e-10 s`, `pstat_pex = 1.29509e-05 W`).

## 2. Engineering Notes

******
** ngspice-47 : Circuit level simulation program
** Compiled with KLU Direct Linear Solver
** The U. C. Berkeley CAD Group
** Copyright 1985-1994, Regents of the University of California.
** Copyright 2001-2026, The ngspice team.
** Please get your ngspice manual from https://ngspice.sourceforge.io/docs.html
** Please file your bug-reports at http://ngspice.sourceforge.net/bugrep.html
** Creation Date: Thu Oct 15 12:58:05 UTC 2026
******
||: No such file or directory

Note: No compatibility mode selected!


Circuit: ** sch_path: /foss/designs/skills/sg13cmos5l_wind_comp/schematic/xschem/wind_comp/wind_comp_tb.sch

Doing analysis at TEMP = 27.000000 and TNOM = 27.000000

Using SPARSE 1.3 as Direct Linear Solver
Note: Starting dynamic gmin stepping
Note: Dynamic gmin stepping completed
 Reference value :  0.00000e+00
No. of Data Rows : 1
ASCII raw file "wind_comp_tb.raw"
Doing analysis at TEMP = 27.000000 and TNOM = 27.000000

Using SPARSE 1.3 as Direct Linear Solver
Note: Starting dynamic gmin stepping
Note: Dynamic gmin stepping completed

Initial Transient Solution
--------------------------

Node                                   Voltage
----                                   -------
xcomp1.x1.votap                         1.0666
vin                                       0.29
xcomp1.x1.tail                        0.427272
vss                                          0
vdd                                        1.2
xcomp1.x1.votan                       0.673842
vh                                         0.9
xcomp1.x1.ibias_en                    0.179032
xcomp1.x1.vom                          0.55445
xcomp1.x1.vop                      4.96897e-05
xcomp1.x1.net2                     4.50246e-05
xcomp1.x1.net1                        0.952043
xcomp1.x1.x4.ibp                      0.653393
xcomp1.x1.x4.vt                       0.954275
xcomp1.x1.x4.n_mrr                    0.394196
xcomp1.x1.en_n                     6.03265e-08
en                                         1.2
xcomp1.net1                                1.2
ibias                                 0.179702
xcomp1.x2.votap                       0.793573
vl                                         0.3
xcomp1.x2.tail                       0.0203013
xcomp1.x2.votan                       0.802642
xcomp1.x2.ibias_en                    0.179032
xcomp1.x2.vom                         0.115453
xcomp1.x2.vop                          0.34875
xcomp1.x2.net2                             1.2
xcomp1.x2.net1                     0.000186358
xcomp1.x2.x4.ibp                      0.653393
xcomp1.x2.x4.vt                        0.60851
xcomp1.x2.x4.n_mrr                    0.488888
xcomp1.x2.en_n                       6.033e-08
xcomp1.net2                        6.02931e-08
xcomp1.x3.net1                             1.2
xcomp1.x3.net2                         1.02641
vout                               5.98745e-08
ven#branch                        -2.32164e-10
vss#branch                         8.77984e-06
vvl#branch                        -7.83915e-13
vvh#branch                        -6.04178e-12
vdd#branch                         -8.7796e-06
vin#branch                        -5.48957e-13

 Reference value :  9.98579e-06
No. of Data Rows : 20043
tplh_pex            =  5.82240e-07 targ=  1.58229e-06 trig=  1.00005e-06
tphl_pex            =  7.54508e-07 targ=  6.75466e-06 trig=  6.00015e-06
tr_pex              =  4.05791e-10 targ=  1.58251e-06 trig=  1.58211e-06
tf_pex              =  4.32784e-10 targ=  6.75486e-06 trig=  6.75443e-06
Doing analysis at TEMP = 27.000000 and TNOM = 27.000000

Using SPARSE 1.3 as Direct Linear Solver
Note: Starting dynamic gmin stepping
Note: Dynamic gmin stepping completed
Note: Starting dynamic gmin stepping
Note: Dynamic gmin stepping completed
 Reference value :  1.18400e+00
No. of Data Rows : 601
vth_l_pex           =  3.01000e-01
vth_h_pex           =  8.99000e-01
pstat_pex           =  1.29509e-05
dc1.dc1.pstat_pex = 1.295087e-05
dc1.dc1.vth_l_pex = 3.010000e-01
dc1.dc1.vth_h_pex = 8.990000e-01
tran1.tplh_pex = 5.822399e-07
tran1.tphl_pex = 7.545081e-07
tran1.tr_pex = 4.057906e-10
tran1.tf_pex = 4.327844e-10
ASCII raw file "14.raw"
Warning: Missing charsets in String to FontSet conversion

The file "14.svg" has the Scalable Vector Graphics format.
ngspice 2 ->

## 3. Principal Code (`principal.spice`)

```spice
.param vdd=1.2 vss=0 vcm=0.6 vrise=0.3
.param vh={vcm+vrise} vl={vcm-vrise}
.param ibias=1u en=1.2 cload=100f rload=1G
.param fin=10k vamp=0.6 tnom=27
.param ac_vdd=0 ac_vss=0
.temp {tnom}
.option method=gear
.option savecurrents
.option filetype=ascii
.option color0=white
.option color1=black
.option hcopydevtype=svg
Vdd vdd 0 dc {vdd} ac {ac_vdd}
Vvh vh 0 dc {vh}
Cload vout 0 {cload}
Rload vout vss {rload}
Vvl vl 0 dc {vl} ac 0
Ibias vdd ibias dc {ibias}
Vss vss 0 dc {vss} ac {ac_vss}
Ven en 0 dc {en}
```

## 4. Active Code (`active.spice`)

```spice
Vin vin 0 pulse(0.29 0.31 1u 100p 100p 5u 10u)
.control
save all
tran 500p 10u
meas tran tplh_pex TRIG v(vin) VAL=0.3 RISE=1 TARG v(vout) VAL=0.6 RISE=1
meas tran tphl_pex TRIG v(vin) VAL=0.3 FALL=1 TARG v(vout) VAL=0.6 FALL=1
meas tran tr_pex TRIG v(vout) VAL=0.12 RISE=1 TARG v(vout) VAL=1.08 RISE=1
meas tran tf_pex TRIG v(vout) VAL=1.08 FALL=1 TARG v(vout) VAL=0.12 FALL=1
set p_tr = $curplot
dc Vin 0 1.2 2m
meas dc vth_l_pex WHEN v(vout)=0.6 RISE=1
meas dc vth_h_pex WHEN v(vout)=0.6 FALL=1
let pstat_vec = -i(Vdd) * v(vdd)
meas dc pstat_pex FIND pstat_vec AT=0.6
set p_dc = $curplot
setplot $p_tr
print {$p_dc}.pstat_pex {$p_dc}.vth_l_pex {$p_dc}.vth_h_pex tplh_pex tphl_pex tr_pex tf_pex
write @name\\.raw v(vin) v(vout)
plot v(vin) v(vout) title "14_post_layout_pex_verification"
set hcopydevtype=svg
hardcopy @name\\.svg v(vin) v(vout) title "14_post_layout_pex_verification"
.endc
```

## 5. Xschem `code_shown.sym` Snippets (`xschem_code_shown.txt`)

```text
C {devices/code_shown.sym} -220 -160 0 0 {name=PRINCIPAL_BLOCK
only_toplevel=true
format="tcleval( @value )"
value="
.param vdd=1.2 vss=0 vcm=0.6 vrise=0.3
.param vh={vcm+vrise} vl={vcm-vrise}
.param ibias=1u en=1.2 cload=100f rload=1G
.param fin=10k vamp=0.6 tnom=27
.param ac_vdd=0 ac_vss=0
.temp {tnom}
.option method=gear
.option savecurrents
.option filetype=ascii
.option color0=white
.option color1=black
.option hcopydevtype=svg
Vdd vdd 0 dc {vdd} ac {ac_vdd}
Vvh vh 0 dc {vh}
Cload vout 0 {cload}
Rload vout vss {rload}
Vvl vl 0 dc {vl} ac 0
Ibias vdd ibias dc {ibias}
Vss vss 0 dc {vss} ac {ac_vss}
Ven en 0 dc {en}
"
place=header}
C {devices/code_shown.sym} -220 80 0 0 {name=14_post_layout_pex_verification
only_toplevel=true
format="tcleval( @value )"
value="
Vin vin 0 pulse(0.29 0.31 1u 100p 100p 5u 10u)
.control
save all
tran 500p 10u
meas tran tplh_pex TRIG v(vin) VAL=0.3 RISE=1 TARG v(vout) VAL=0.6 RISE=1
meas tran tphl_pex TRIG v(vin) VAL=0.3 FALL=1 TARG v(vout) VAL=0.6 FALL=1
meas tran tr_pex TRIG v(vout) VAL=0.12 RISE=1 TARG v(vout) VAL=1.08 RISE=1
meas tran tf_pex TRIG v(vout) VAL=1.08 FALL=1 TARG v(vout) VAL=0.12 FALL=1
set p_tr = $curplot
dc Vin 0 1.2 2m
meas dc vth_l_pex WHEN v(vout)=0.6 RISE=1
meas dc vth_h_pex WHEN v(vout)=0.6 FALL=1
let pstat_vec = -i(Vdd) * v(vdd)
meas dc pstat_pex FIND pstat_vec AT=0.6
set p_dc = $curplot
setplot $p_tr
print {$p_dc}.pstat_pex {$p_dc}.vth_l_pex {$p_dc}.vth_h_pex tplh_pex tphl_pex tr_pex tf_pex
write @name\\.raw v(vin) v(vout)
plot v(vin) v(vout) title \"14_post_layout_pex_verification\"
set hcopydevtype=svg
hardcopy @name\\.svg v(vin) v(vout) title \"14_post_layout_pex_verification\"
.endc
"
place=end}
```

## 6. Result Figures

### Figure 1: 14_post_layout_pex_verification — 14.svg

![14_post_layout_pex_verification — 14_post_layout_pex_verification.svg](figures/14_post_layout_pex_verification.svg)
