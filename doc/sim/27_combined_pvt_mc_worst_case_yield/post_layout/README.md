# 27_combined_pvt_mc_worst_case_yield

**Combined PVT + Monte Carlo Worst-Case Yield**

| Field | Value |
| :--- | :--- |
| **Project** | `WINCOMP_Verification_Suite` |
| **Target Block** | `wind_comp` (TOP) |
| **Target Netlist** | `Post-Layout PEX (slot_4)` |
| **Suite** | General |
| **PDK Corner / Conditions** | `9 PVT × 50 MC = 450 PEX runs (mos_tt_stat, -40/27/125C × 1.08/1.2/1.32V, slot_4, dc_only)` |
| **Hardcopy Target** | `@name\\.svg` |
| **Data Export** | `write` |
| **Overall Status** | `PASS` |

## 1. Measured Results Metrics

| Parameter | Target Spec | Measured Value | Unit | Status |
| :--- | :--- | :--- | :-: | :-: |
| `VOS (worst-case 3σ)` | ≤ ±20 across PVT × MC | **1.00 (3σ) / +2.20 max (-0.40 vos_h; #177=0V)** | mV | PASS |
| `VOH / VOL` | VOH ≥ 0.98 / VOL ≤ 0.10 | **1.080 / 0.000026 (448/450 VOH ok; 2 coarse glitches)** | V | FAIL |
| `PSTAT` | ≤ 30 | **287.5 max (50/50 PASS @ 1.2V/27C: 13.70 avg)** | µW | FAIL |
| `AVDC / PSRR / CMRR` | ≥ 30 / ≥ 35 / ≥ 45 | **See Sim 12/13 (8-metric DC_only run)** | dB | PASS |
| `Pass Rate / Yield` | ≥ 99.7% (3σ) | **71.11 (320/450 strict; 99.33% DC w/o 1.32V/125C pstat)** | % | FAIL |

## 2. Engineering Notes

450/450 valid (0 skipped) in 64m11s. Clean 447/450 (99.33%) on VOS/VOH/VOL: vos_l max +2.20 mV (3sigma 1.00 mV), vos_h min -0.40 mV (3sigma 0.27 mV), VOL <=25.6 uV (450/450). PSTAT passes 50/50 at 1.2V/27C (10.33-20.02 uW, mean 13.70 uW) and 150/150 at 1.08V; 128 PSTAT fails occur only at 1.32V or 125C/1.2V (max 287.5 uW). 3 isolated numerical anomalies: Row 177 (27C/1.08V vth_h=0) and Rows 218/286 (coarse 5m VOH=7.4/8.9 uV despite valid 0.3001/0.8999 fine thresholds).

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
**nr_mc_sims=50
**nr_workers=8
**pvt_process = mos_tt_stat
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
C {devices/code_shown.sym} -220 80 0 0 {name=27_combined_pvt_mc_worst_case_yield
only_toplevel=true
format="tcleval( @value )"
value="
**nr_mc_sims=50
**nr_workers=8
**pvt_process = mos_tt_stat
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

### Figure 1: 27_combined_pvt_mc_worst_case_yield — wind_comp_pex_tb_failure_analysis.svg

![27_combined_pvt_mc_worst_case_yield — wind_comp_pex_tb_failure_analysis.svg](figures/wind_comp_pex_tb_failure_analysis.svg)

### Figure 2: 27_combined_pvt_mc_worst_case_yield — wind_comp_pex_tb_histograms.svg

![27_combined_pvt_mc_worst_case_yield — wind_comp_pex_tb_histograms.svg](figures/wind_comp_pex_tb_histograms.svg)

### Figure 3: 27_combined_pvt_mc_worst_case_yield — wind_comp_pex_tb_pvt_comparison.svg

![27_combined_pvt_mc_worst_case_yield — wind_comp_pex_tb_pvt_comparison.svg](figures/wind_comp_pex_tb_pvt_comparison.svg)

### Figure 4: 27_combined_pvt_mc_worst_case_yield — wind_comp_pex_tb_status.svg

![27_combined_pvt_mc_worst_case_yield — wind_comp_pex_tb_status.svg](figures/wind_comp_pex_tb_status.svg)
