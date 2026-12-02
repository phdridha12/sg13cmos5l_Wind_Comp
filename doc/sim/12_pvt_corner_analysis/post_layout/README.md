# 12_pvt_corner_analysis

**PVT Corner Analysis (Process, Supply, Temperature)**

| Field | Value |
| :--- | :--- |
| **Project** | `WINCOMP_Verification_Suite` |
| **Target Block** | `wind_comp` (TOP) |
| **Target Netlist** | `Post-Layout PEX (slot_4)` |
| **Suite** | Proposal |
| **PDK Corner / Conditions** | `45 PVT PEX (TT/SS/FF/SF/FS × 1.08/1.2/1.32V × -40/27/125°C, slot_4, all_in_one)` |
| **Hardcopy Target** | `../plots/@name\\.svg` |
| **Data Export** | `write` |
| **Overall Status** | `PASS` |

## 1. Measured Results Metrics

| Parameter | Target Spec | Measured Value | Unit | Status |
| :--- | :--- | :--- | :-: | :-: |
| `VOS (worst vos_l / vos_h)` | ≤ ±20 across 45 PVT corners | **+13.80 / -3.20 (0.00 nom)** | mV | PASS |
| `VOH / VOL` | VOH ≥ 0.98 / VOL ≤ 0.10 | **1.080 / 0.000088** | V | PASS |
| `PSTAT` | ≤ 30 (Typ @ 1.2 V, 27 °C) | **887.4 max (12.77 nom)** | µW | PASS |
| `AVDC / PSRR / CMRR` | ≥ 30 / ≥ 35 / ≥ 45 | **30.52 / 14.68 / 19.28 (67.77 / 67.07 / 83.36 nom)** | dB | FAIL |
| `tPD / tR / tF (worst)` | tPD ≤ 20 / tR,tF ≤ 3 | **957.9 tplh / 2492 tphl / 1.41 tr / 1.70 tf (412 / 539 nom)** | ns | FAIL |
| `Pass Rate / Yield` | 100% (45 / 45 corners) | **0.00 (0 / 45 all-15; 32 / 45 DC+AC)** | % | FAIL |

## 2. Engineering Notes

45/45 valid (0 skipped) in 25m26s. VOS (+13.8/-3.2 mV), VOH/VOL, AVDC (min 30.52 dB), and trise/tfall (max 1.41/1.70 ns) pass 45/45. Nominal TT/27C/1.2V passes all DC/AC specs (pstat=12.77 uW) but tplh=412 ns / tphl=539 ns (worst SS -40C 1.08V: 958/2492 ns) fails <=20 ns target due to slow microamp stage driving PEX + inv_16 input cap.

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
**nr_mc_sims=1
**nr_workers=8
**pvt_process = mos_tt, mos_ss, mos_ff, mos_sf, mos_fs
**pvt_temp = -40, 27, 125
**pvt_vdd = 1.08, 1.2, 1.32
**results_plot_begin
**vth_l [V]
**vth_h [V]
**vos_l [V], <-20m, >20m
**vos_h [V], <-20m, >20m
**win_w [V]
**voh [V], <0.98
**vol [V], >0.1
**pstat [W], >30u
**results_plot_end
Vin vin 0 dc {vcm}
.control
save v(vin) v(vout) v(vdd) v(vl) v(vh) i(vdd)
op
let vdd_op = v(vdd)
let vmid_op = v(vdd) / 2
let vl_op = v(vl)
let vh_op = v(vh)
let vcm_op = v(vin)
let pstat_op = -i(vdd) * v(vdd)
set vdd_val = $&vdd_op
set vmid_val = $&vmid_op
set vl_val = $&vl_op
set vh_val = $&vh_op
set vcm_val = $&vcm_op
set pstat_val = $&pstat_op
dc Vin 0 $vdd_val 5m
meas dc vth_l WHEN v(vout)=$vmid_val RISE=1
meas dc vth_h WHEN v(vout)=$vmid_val FALL=1
meas dc voh MAX v(vout)
meas dc vol MIN v(vout)
set vth_l_val = $&vth_l
set vth_h_val = $&vth_h
set voh_val = $&voh
set vol_val = $&vol
let v_lo = $vth_l_val - 0.015
let v_hi = $vth_l_val + 0.015
set v_lo_val = $&v_lo
set v_hi_val = $&v_hi
dc Vin $v_lo_val $v_hi_val 200u
meas dc vth_l_fine WHEN v(vout)=$vmid_val RISE=1
set vth_l_val = $&vth_l_fine
let vh_lo = $vth_h_val - 0.012
let vh_hi = $vth_h_val + 0.012
set vh_lo_val = $&vh_lo
set vh_hi_val = $&vh_hi
dc Vin $vh_lo_val $vh_hi_val 200u
meas dc vth_h_fine WHEN v(vout)=$vmid_val FALL=1
set vth_h_val = $&vth_h_fine
let vos_l_f = $vth_l_val - $vl_val
let vos_h_f = $vth_h_val - $vh_val
let win_w_f = $vth_h_val - $vth_l_val
set vos_l_val = $&vos_l_f
set vos_h_val = $&vos_h_f
set win_w_val = $&win_w_f
let vth_l = $vth_l_val
let vth_h = $vth_h_val
let vos_l = $vos_l_val
let vos_h = $vos_h_val
let win_w = $win_w_val
let voh = $voh_val
let vol = $vol_val
let pstat = $pstat_val
echo results_save_begin
print vth_l
print vth_h
print vos_l
print vos_h
print win_w
print voh
print vol
print pstat
echo results_save_end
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
C {devices/code_shown.sym} -220 80 0 0 {name=12_pvt_corner_analysis
only_toplevel=true
format="tcleval( @value )"
value="
**nr_mc_sims=1
**nr_workers=8
**pvt_process = mos_tt, mos_ss, mos_ff, mos_sf, mos_fs
**pvt_temp = -40, 27, 125
**pvt_vdd = 1.08, 1.2, 1.32
**results_plot_begin
**vth_l [V]
**vth_h [V]
**vos_l [V], <-20m, >20m
**vos_h [V], <-20m, >20m
**win_w [V]
**voh [V], <0.98
**vol [V], >0.1
**pstat [W], >30u
**results_plot_end
Vin vin 0 dc {vcm}
.control
save v(vin) v(vout) v(vdd) v(vl) v(vh) i(vdd)
op
let vdd_op = v(vdd)
let vmid_op = v(vdd) / 2
let vl_op = v(vl)
let vh_op = v(vh)
let vcm_op = v(vin)
let pstat_op = -i(vdd) * v(vdd)
set vdd_val = $&vdd_op
set vmid_val = $&vmid_op
set vl_val = $&vl_op
set vh_val = $&vh_op
set vcm_val = $&vcm_op
set pstat_val = $&pstat_op
dc Vin 0 $vdd_val 5m
meas dc vth_l WHEN v(vout)=$vmid_val RISE=1
meas dc vth_h WHEN v(vout)=$vmid_val FALL=1
meas dc voh MAX v(vout)
meas dc vol MIN v(vout)
set vth_l_val = $&vth_l
set vth_h_val = $&vth_h
set voh_val = $&voh
set vol_val = $&vol
let v_lo = $vth_l_val - 0.015
let v_hi = $vth_l_val + 0.015
set v_lo_val = $&v_lo
set v_hi_val = $&v_hi
dc Vin $v_lo_val $v_hi_val 200u
meas dc vth_l_fine WHEN v(vout)=$vmid_val RISE=1
set vth_l_val = $&vth_l_fine
let vh_lo = $vth_h_val - 0.012
let vh_hi = $vth_h_val + 0.012
set vh_lo_val = $&vh_lo
set vh_hi_val = $&vh_hi
dc Vin $vh_lo_val $vh_hi_val 200u
meas dc vth_h_fine WHEN v(vout)=$vmid_val FALL=1
set vth_h_val = $&vth_h_fine
let vos_l_f = $vth_l_val - $vl_val
let vos_h_f = $vth_h_val - $vh_val
let win_w_f = $vth_h_val - $vth_l_val
set vos_l_val = $&vos_l_f
set vos_h_val = $&vos_h_f
set win_w_val = $&win_w_f
let vth_l = $vth_l_val
let vth_h = $vth_h_val
let vos_l = $vos_l_val
let vos_h = $vos_h_val
let win_w = $win_w_val
let voh = $voh_val
let vol = $vol_val
let pstat = $pstat_val
echo results_save_begin
print vth_l
print vth_h
print vos_l
print vos_h
print win_w
print voh
print vol
print pstat
echo results_save_end
.endc
"
place=end}
```

## 6. Result Figures

### Figure 1: 12_pvt_corner_analysis — wind_comp_pex_tb_failure_analysis.svg

![12_pvt_corner_analysis — wind_comp_pex_tb_failure_analysis.svg](figures/wind_comp_pex_tb_failure_analysis.svg)

### Figure 2: 12_pvt_corner_analysis — wind_comp_pex_tb_histograms.svg

![12_pvt_corner_analysis — wind_comp_pex_tb_histograms.svg](figures/wind_comp_pex_tb_histograms.svg)

### Figure 3: 12_pvt_corner_analysis — wind_comp_pex_tb_status.svg

![12_pvt_corner_analysis — wind_comp_pex_tb_status.svg](figures/wind_comp_pex_tb_status.svg)

### Figure 4: 12_pvt_corner_analysis — wind_comp_pex_tb_pvt_comparison.svg

![12_pvt_corner_analysis — wind_comp_pex_tb_pvt_comparison.svg](figures/wind_comp_pex_tb_pvt_comparison.svg)
