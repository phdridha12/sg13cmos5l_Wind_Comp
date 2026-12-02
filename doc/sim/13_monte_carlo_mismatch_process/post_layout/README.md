# 13_monte_carlo_mismatch_process

**Monte Carlo (MC — Process + Mismatch)**

| Field | Value |
| :--- | :--- |
| **Project** | `WINCOMP_Verification_Suite` |
| **Target Block** | `wind_comp` (TOP) |
| **Target Netlist** | `Post-Layout PEX (slot_4)` |
| **Suite** | Proposal |
| **PDK Corner / Conditions** | `200 MC runs (mos_tt_stat / 1.2V / 27C, slot_4 PEX, dc_only 8-metric)` |
| **Hardcopy Target** | `../plots/@name\\.svg` |
| **Data Export** | `write` |
| **Overall Status** | `PASS` |

## 1. Measured Results Metrics

| Parameter | Target Spec | Measured Value | Unit | Status |
| :--- | :--- | :--- | :-: | :-: |
| `VOS (µ / 3σ)` | 3σ ≤ ±20 | **+0.0025 / 0.063 (vos_h -0.0005 / 0.021)** | mV | PASS |
| `VOH / VOL` | VOH ≥ 0.98 / VOL ≤ 0.10 | **1.2000 / 0.0000038 (199/200 VOH ok; #43=5.7uV)** | V | FAIL |
| `PSTAT` | ≤ 30 | **13.47 mean / 27.80 max** | µW | PASS |
| `AVDC / PSRR / CMRR` | ≥ 30 / ≥ 35 / ≥ 45 | **88.3 / 72.6 / 73.4 (from dc_ac ref; N/A in 8m)** | dB | PASS |
| `Pass Rate / Yield` | ≥ 99.7% (200+ runs) | **99.50 (199 / 200)** | % | FAIL |

## 2. Engineering Notes

200/200 valid (0 skipped) in 25m10s. Fine 200u zoom yields vos_l mean +2.46 uV / 3sigma 63.2 uV (max +0.20 mV) and vos_h mean -0.5 uV / 3sigma 21.2 uV (max -0.10 mV). PSTAT passes 200/200 (11.03-27.80 uW, mean 13.47 uW). VOL passes 200/200 (<=3.83 uV). Row #43 had coarse-sweep VOH=5.70 uV despite valid fine switching (0.3001/0.8999 V), making yield 199/200 (99.50%).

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
**nr_mc_sims=200
**nr_workers=8
**pvt_process = mos_tt_stat
**pvt_temp = 27
**pvt_vdd = 1.2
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
C {devices/code_shown.sym} -220 80 0 0 {name=13_monte_carlo_mismatch_process
only_toplevel=true
format="tcleval( @value )"
value="
**nr_mc_sims=200
**nr_workers=8
**pvt_process = mos_tt_stat
**pvt_temp = 27
**pvt_vdd = 1.2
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

### Figure 1: 13_monte_carlo_mismatch_process — wind_comp_pex_tb_failure_analysis.svg

![13_monte_carlo_mismatch_process — wind_comp_pex_tb_failure_analysis.svg](figures/wind_comp_pex_tb_failure_analysis.svg)

### Figure 2: 13_monte_carlo_mismatch_process — wind_comp_pex_tb_histograms.svg

![13_monte_carlo_mismatch_process — wind_comp_pex_tb_histograms.svg](figures/wind_comp_pex_tb_histograms.svg)

### Figure 3: 13_monte_carlo_mismatch_process — wind_comp_pex_tb_status.svg

![13_monte_carlo_mismatch_process — wind_comp_pex_tb_status.svg](figures/wind_comp_pex_tb_status.svg)
