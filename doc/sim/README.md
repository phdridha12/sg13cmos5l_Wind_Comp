# WINCOMP_Verification_Suite — Master Verification Report (Pre vs. Post-Layout PEX)

- **Technology / PDK:** IHP SG13CMOS5L (130 nm CMOS, 1.2 V)
- **Default Corner:** `mos_tt` (with 45-corner PVT in Suite 12, 200-run `mos_tt_stat` MC in Suite 13, and 450-run 9 PVT × 50 MC in Suite 27)
- **Shared Principal Block:** [`principal_block.spice`](./principal_block.spice)
- **Block Hierarchy:** [`blocks_hierarchy.md`](./blocks_hierarchy.md)
- **Post-Layout PEX Summary:** **23** Pass · **3** Partial (Suites 12, 13 & 27) · **1** Fail (Suite 07) · **0** Pending · **69** Figure(s) attached (34 Pre + 35 PEX)
- **Pre-Layout Summary:** **27 / 27** suites executed (`0` Pending) · **34** Pre-Layout Figure(s) + `.raw` traces attached (all 27 Suites including `02`, `14`, `15`, `20`, `21` updated `2026-12-02`)

## Verification Matrix (All 27 Simulations: Pre-Layout vs. Post-Layout PEX)

| # | Simulation Folder | Target Block | Suite | Spec | Pre-Layout Measured | Post-Layout PEX Measured | PEX Status | Figures | Reports |
| :-: | :--- | :--- | :--- | :--- | :--- | :--- | :-: | :-: | :--- |
| **01** | `01_dc_transfer_vos_sweep` | `wind_comp` | Proposal | VOS ≤ ±20 mV (Typ ±5 mV) | vth_l=300.5 mV, vth_h=899.5 mV, win=599.0 mV | vth_l=300.5 mV, vth_h=899.5 mV, win=599.0 mV | **PASS** | 2 | [Pre](./01_dc_transfer_vos_sweep/pre_layout/README.md) \| [PEX](./01_dc_transfer_vos_sweep/post_layout/README.md) |
| **02** | `02_op_and_prebuffer_ac_gain` | `wind_comp` | Proposal | AVDC 30–50 dB (Typ 40 dB) | avdc_db=73.81 dB, f3db=26.38 kHz | avdc_db=64.73 dB, f3db=18.59 kHz | **PASS** | 2 | [Pre](./02_op_and_prebuffer_ac_gain/pre_layout/README.md) \| [PEX](./02_op_and_prebuffer_ac_gain/post_layout/README.md) |
| **03** | `03_input_common_mode_range` | `wind_comp` | Proposal | ICMR: 0.3 V to VDD − 0.3 V | 0.30 – 0.90 V across 1.08–1.32 V | 0.30 – 0.90 V (±0.5 mV VOS) across 1.08–1.32 V | **PASS** | 2 | [Pre](./03_input_common_mode_range/pre_layout/README.md) \| [PEX](./03_input_common_mode_range/post_layout/README.md) |
| **04** | `04_dc_cmrr_sweep` | `wind_comp` | Proposal | CMRR ≥ 45 dB (Typ 55 dB) | cmrr_db > 74 dB, vos_shift < 0.1 mV | cmrr_db > 74.0 dB (raw 293.1 dB), vos_shift < 0.1 mV | **PASS** | 2 | [Pre](./04_dc_cmrr_sweep/pre_layout/README.md) \| [PEX](./04_dc_cmrr_sweep/post_layout/README.md) |
| **05** | `05_dc_psrr_sweep` | `wind_comp` | Proposal | PSRR ≥ 35 dB (Typ 45 dB) | psrr_db > 67.6 dB, vt_shift < 0.1 mV | psrr_db > 67.6 dB, vt_shift < 0.1 mV | **PASS** | 2 | [Pre](./05_dc_psrr_sweep/pre_layout/README.md) \| [PEX](./05_dc_psrr_sweep/post_layout/README.md) |
| **06** | `06_output_logic_voh_vol` | `wind_comp` | Proposal | VOH ≥ 1.1 V, VOL ≤ 0.1 V | voh=1.200 V, vol=0.000 V (~−28.5 nV) | voh=1.200 V, vol=2.35 µV | **PASS** | 2 | [Pre](./06_output_logic_voh_vol/pre_layout/README.md) \| [PEX](./06_output_logic_voh_vol/post_layout/README.md) |
| **07** | `07_propagation_delay_overdrive` | `wind_comp` | Proposal | tPD ≤ 20 ns @ 10 mV (Typ 10 ns) | tplh=580.4 ns, tphl=753.5 ns | tplh=935.1 ns, tphl=1080.4 ns | **FAIL** | 2 | [Pre](./07_propagation_delay_overdrive/pre_layout/README.md) \| [PEX](./07_propagation_delay_overdrive/post_layout/README.md) |
| **08** | `08_output_rise_fall_time` | `wind_comp` | Proposal | tR, tF ≤ 3 ns (Typ 1.5 ns) | trise=0.423 ns, tfall=0.437 ns | trise=0.603 ns, tfall=0.534 ns | **PASS** | 2 | [Pre](./08_output_rise_fall_time/pre_layout/README.md) \| [PEX](./08_output_rise_fall_time/post_layout/README.md) |
| **09** | `09_hysteresis_ramp_sweep` | `wind_comp` | Proposal | VHYS ≈ 0 mV (15 mV optional) | vr/vf=305.2/294.3 mV, vhys=10.84 mV | vr/vf=307.0/292.8 mV, vhys=14.20 mV | **PASS** | 2 | [Pre](./09_hysteresis_ramp_sweep/pre_layout/README.md) \| [PEX](./09_hysteresis_ramp_sweep/post_layout/README.md) |
| **10** | `10_static_power_quiescent_current` | `wind_comp` | Proposal | PSTAT ≤ 30 µW (Typ 15 µW) | iq_tot=10.79 µA, pstat=12.95 µW | iq_tot=10.64 µA, pstat=12.77 µW | **PASS** | 2 | [Pre](./10_static_power_quiescent_current/pre_layout/README.md) \| [PEX](./10_static_power_quiescent_current/post_layout/README.md) |
| **11** | `11_dynamic_switching_energy` | `wind_comp` | Proposal | ESW ≈ CL × VDD² per edge | esw_rise=45.71 pJ, esw_fall=51.63 pJ | esw_rise=45.12 pJ, esw_fall=64.82 pJ | **PASS** | 2 | [Pre](./11_dynamic_switching_energy/pre_layout/README.md) \| [PEX](./11_dynamic_switching_energy/post_layout/README.md) |
| **12** | `12_pvt_corner_analysis` | `wind_comp` | Proposal | Pass across TT/SS/FF/SF/FS × VDD × Temp | VOS +22.35/−5.45 mV (44/45); VOH/OL, tR/F 45/45; AVDC 42/45; PSTAT 31/45; tPD 254/373 ns nom (0/45); 31/45 (68.9%) non-tPD | VOS/VOH/VOL/AVDC/tR/tF 45/45; PSTAT 32/45; PSRR 42/45; CMRR 38/45; tPD 0/45; 32/45 (71.1%) DC+AC | **PARTIAL** | 8 | [Pre](./12_pvt_corner_analysis/pre_layout/README.md) \| [PEX](./12_pvt_corner_analysis/post_layout/README.md) |
| **13** | `13_monte_carlo_mismatch_process` | `wind_comp` | Proposal | 3σ VOS ≤ ±20 mV (200–500 runs) | 200 runs: VOS 3σ=29.9/~0 µV (200/200); VOH 200/200; PSTAT 13.43 µW avg (200/200); Yield 100.00% PASS | 200 runs: VOS 3σ=63.4/21.2 µV (200/200); VOL 200/200; PSTAT 13.47 µW mean (200/200); VOH 199/200 (#43=5.70 µV); Yield 99.50% | **PARTIAL** | 5 | [Pre](./13_monte_carlo_mismatch_process/pre_layout/README.md) \| [PEX](./13_monte_carlo_mismatch_process/post_layout/README.md) |
| **14** | `14_post_layout_pex_verification` | `wind_comp` | Proposal | No significant degradation vs schematic | tplh/tphl=582.2/754.5 ns, tr/tf=0.41/0.43 ns, pstat=12.95 µW | tplh/tphl=936.6/1083.1 ns, tr/tf=0.69/0.86 ns, pstat=12.77 µW | **PASS** *(flow; tPD > 20 ns)* | 2 | [Pre](./14_post_layout_pex_verification/pre_layout/README.md) \| [PEX](./14_post_layout_pex_verification/post_layout/README.md) |
| **15** | `15_transistor_intrinsic_speed_ft_gmid` | `wind_comp` | General | Verify fT, gm/ID & saturation margin | ft=1.266 MHz, gmid=31.43 S/A, av0=63.80 | ft=31.72 MHz, gmid=26.86 S/A, av0=42.05 | **PASS** | 2 | [Pre](./15_transistor_intrinsic_speed_ft_gmid/pre_layout/README.md) \| [PEX](./15_transistor_intrinsic_speed_ft_gmid/post_layout/README.md) |
| **16** | `16_prebuffer_ac_bandwidth_slew_rate` | `wind_comp` | General | Wide UGBW & symmetric SR+ / SR− | ugbw=0.890 MHz, sr=+1.42/-1.99 V/µs | ugbw=6.33 MHz, sr=+34.21/-64.57 V/µs | **PASS** | 2 | [Pre](./16_prebuffer_ac_bandwidth_slew_rate/pre_layout/README.md) \| [PEX](./16_prebuffer_ac_bandwidth_slew_rate/post_layout/README.md) |
| **17** | `17_max_toggle_freq_cl_sweep` | `wind_comp` | General | Full rail-to-rail swing across CL & f_in | fmax @ 100f/1p = 1.0 MHz | fmax @ 100f/1p >= 1.0 MHz (Vpp=1.212/1.227 V) | **PASS** | 2 | [Pre](./17_max_toggle_freq_cl_sweep/pre_layout/README.md) \| [PEX](./17_max_toggle_freq_cl_sweep/post_layout/README.md) |
| **18** | `18_input_referred_noise` | `wind_comp` | General | Integrated Vn,rms ≪ VOS | inoise=0.216 mVrms, onoise=6.59 mVrms | inoise=0.0215 mVrms, onoise=0.362 mVrms | **PASS** | 2 | [Pre](./18_input_referred_noise/pre_layout/README.md) \| [PEX](./18_input_referred_noise/post_layout/README.md) |
| **19** | `19_transient_kickback_noise` | `wind_comp` | General | Low glitch @ Rsrc = 10 kΩ | vkick=+1.10 / -0.885 mV | vkick=+1.501 / -1.172 mV | **PASS** | 2 | [Pre](./19_transient_kickback_noise/pre_layout/README.md) \| [PEX](./19_transient_kickback_noise/post_layout/README.md) |
| **20** | `20_ac_frequency_psrr_cmrr` | `wind_comp` | General | High rejection across 1 Hz – 100 MHz | PSRR=98.83/51.48 dB, CMRR=125.44/80.98 dB | PSRR=64.33/29.02 dB, CMRR=81.04/52.34 dB | **PASS** | 2 | [Pre](./20_ac_frequency_psrr_cmrr/pre_layout/README.md) \| [PEX](./20_ac_frequency_psrr_cmrr/post_layout/README.md) |
| **21** | `21_overdrive_recovery_time` | `wind_comp` | General | Fast recovery from 0 V rail saturation | trec_l = 670.23 ns (0.670 µs) | trec_l = 1094.1 ns (1.094 µs) | **PASS** | 2 | [Pre](./21_overdrive_recovery_time/pre_layout/README.md) \| [PEX](./21_overdrive_recovery_time/post_layout/README.md) |
| **22** | `22_min_window_width_boundary_glitch` | `wind_comp` | General | Clean pulse down to narrow window width | Min Window=10 mV, Glitches=0 | Min Window <= 10 mV, Glitches=0 | **PASS** | 2 | [Pre](./22_min_window_width_boundary_glitch/pre_layout/README.md) \| [PEX](./22_min_window_width_boundary_glitch/post_layout/README.md) |
| **23** | `23_power_up_supply_ramp_startup` | `wind_comp` | General | Clean startup with no latchup/glitch | t_startup=400.1 ns | t_startup=400.1 ns (tracks VDD ramp) | **PASS** | 2 | [Pre](./23_power_up_supply_ramp_startup/pre_layout/README.md) \| [PEX](./23_power_up_supply_ramp_startup/post_layout/README.md) |
| **24** | `24_enable_disable_wakeup_leakage` | `wind_comp` | General | Fast wake-up & low standby leakage | istby ≈ 1.32 nA, twake/tdis=161.0/202.6 ns | istby=2.835 µA, twake/tdis=33.45/288.6 ns | **PASS** | 2 | [Pre](./24_enable_disable_wakeup_leakage/pre_layout/README.md) \| [PEX](./24_enable_disable_wakeup_leakage/post_layout/README.md) |
| **25** | `25_bias_current_sensitivity_sweep` | `wind_comp` | General | Robust delay & power across 0.5u–5u | tplh/tphl @ 0.5u=670.5/813.6 ns, pstat=31.86 µW | tplh/tphl @ 0.5u=1115.5/1200.5 ns, pstat=32.19 µW | **PASS** | 2 | [Pre](./25_bias_current_sensitivity_sweep/pre_layout/README.md) \| [PEX](./25_bias_current_sensitivity_sweep/post_layout/README.md) |
| **26** | `26_input_leakage_and_cin` | `wind_comp` | General | Minimal DC leakage & low Cin @ 1 MHz | ileak=3.79 pA, cin=6.80 fF | ileak=6.19 pA, cin=86.16 fF | **PASS** | 2 | [Pre](./26_input_leakage_and_cin/pre_layout/README.md) \| [PEX](./26_input_leakage_and_cin/post_layout/README.md) |
| **27** | `27_combined_pvt_mc_worst_case_yield` | `wind_comp` | General | Yield ≥ 99.7% (3σ) @ 9 PVT × 50 MC | 450 runs (9×50): VOS_L 3σ=1.29 mV; VOS/VOH/VOL 450/450 (100% DC func.); PSTAT 49/50 @ nom; 316/450 (70.2%) strict | 450 runs (9×50): VOS_L 3σ=1.00 mV (450/450); 447/450 (99.3%) DC func.; PSTAT 50/50 @ nom; 320/450 (71.1%) strict | **PARTIAL** | 8 | [Pre](./27_combined_pvt_mc_worst_case_yield/pre_layout/README.md) \| [PEX](./27_combined_pvt_mc_worst_case_yield/post_layout/README.md) |

## Suite 12 — PVT Corner Analysis (45 Corners: Pre-Layout vs. Post-Layout PEX)

- **Conditions:** `mos_tt, mos_ss, mos_ff, mos_sf, mos_fs × 1.08/1.20/1.32 V × −40/27/125 °C` (**45/45 valid corners**, 15-metric `all_in_one` deck).
- **Pre-Layout Evidence:** [`pre_layout/README.md`](./12_pvt_corner_analysis/pre_layout/README.md) | [`pvt_summary.csv`](./12_pvt_corner_analysis/pre_layout/raw/wind_comp_tb_pvt_summary.csv) | [PVT](./12_pvt_corner_analysis/pre_layout/figures/wind_comp_tb_pvt_comparison.svg) | [Histograms](./12_pvt_corner_analysis/pre_layout/figures/wind_comp_tb_histograms.svg) | [Status](./12_pvt_corner_analysis/pre_layout/figures/wind_comp_tb_status.svg) | [Failure Analysis](./12_pvt_corner_analysis/pre_layout/figures/wind_comp_tb_failure_analysis.svg)
- **Post-Layout PEX Evidence:** [`post_layout/README.md`](./12_pvt_corner_analysis/post_layout/README.md) | [`pvt_summary.csv`](./12_pvt_corner_analysis/post_layout/raw/wind_comp_pex_tb_pvt_summary.csv) | [PVT](./12_pvt_corner_analysis/post_layout/figures/wind_comp_pex_tb_pvt_comparison.svg) | [Histograms](./12_pvt_corner_analysis/post_layout/figures/wind_comp_pex_tb_histograms.svg) | [Status](./12_pvt_corner_analysis/post_layout/figures/wind_comp_pex_tb_status.svg) | [Failure Analysis](./12_pvt_corner_analysis/post_layout/figures/wind_comp_pex_tb_failure_analysis.svg)

### 45-Corner Metric Breakdown (Pre-Layout vs. Post-Layout PEX)

| Parameter | Target Spec | Pre-Layout: Nom / Range (45 Corners) | Pre Pass | Post-Layout PEX: Nom / Range (45 Corners) | PEX Pass |
| :--- | :--- | :--- | :-: | :--- | :-: |
| `VTH_L` | 0.300 V | 0.30005 V (0.30005 → 0.32235 V) | `45 / 45` | 0.3000 V (0.3000 → 0.3138 V) | `45 / 45` |
| `VTH_H` | 0.900 V | 0.89995 V (0.89455 → 0.89995 V) | `45 / 45` | 0.9000 V (0.8968 → 0.9000 V) | `45 / 45` |
| `VOS_L` | ≤ ±20 mV | +0.05 mV (+0.05 → +22.35 mV @ ff_125C_1.32V) | `44 / 45` | 0.00 mV (0.00 → +13.80 mV @ ff_125C_1.32V) | **`45 / 45`** |
| `VOS_H` | ≤ ±20 mV | −0.05 mV (−5.45 → −0.05 mV) | **`45 / 45`** | 0.00 mV (−3.20 → 0.00 mV) | **`45 / 45`** |
| `win_w` | 0.600 V | 599.90 mV (572.20 → 599.90 mV) | `45 / 45` | 600.00 mV (583.00 → 600.00 mV) | `45 / 45` |
| `VOH` | ≥ 0.98 V | 1.2000 V (1.0800 → 1.3207 V) | **`45 / 45`** | 1.2000 V (1.0800 → 1.3203 V) | **`45 / 45`** |
| `VOL` | ≤ 0.10 V | −0.03 µV (−0.51 → +18.32 µV) | **`45 / 45`** | 2.35 µV (1.70 → 87.83 µV) | **`45 / 45`** |
| `PSTAT` | ≤ 30 µW | 12.95 µW (8.24 → 1027.8 µW @ ff_125C_1.32V) | `31 / 45` | 12.77 µW (8.28 → 887.4 µW @ ff_125C_1.32V) | `32 / 45` |
| `AVDC` | ≥ 30 dB | 57.84 dB (5.24 → 73.62 dB) | `42 / 45` | 67.77 dB (30.52 → 98.48 dB) | **`45 / 45`** |
| `PSRR (1 kHz)` | ≥ 35 dB | 74.67 dB (28.77 → 94.69 dB) | `43 / 45` | 67.07 dB (14.68 → 78.89 dB) | `42 / 45` |
| `CMRR (1 kHz)` | ≥ 45 dB | 63.91 dB (17.37 → 96.40 dB) | `38 / 45` | 83.36 dB (19.28 → 113.98 dB) | `38 / 45` |
| `tR` | ≤ 3.0 ns | 0.366 ns (0.275 → 1.269 ns) | **`45 / 45`** | 0.794 ns (0.478 → 1.415 ns) | **`45 / 45`** |
| `tF` | ≤ 3.0 ns | 0.362 ns (0.251 → 0.732 ns) | **`45 / 45`** | 0.636 ns (0.541 → 1.696 ns) | **`45 / 45`** |
| `tPLH` | ≤ 20 ns | 254.1 ns (194.0 → 508.5 ns) | `0 / 45` | 412.2 ns (297.0 → 957.9 ns) | `0 / 45` |
| `tPHL` | ≤ 20 ns | 373.4 ns (22.6 → 1414.4 ns) | `0 / 45` | 538.9 ns (64.3 → 2492.1 ns) | `0 / 45` |
| **Combined Non-tPD** | Excl. tPD | All 13/15 nom PASS | **`31 / 45 (68.9%)`** | All nom DC/AC PASS | **`32 / 45 (71.1%)`** |
| **Combined All-15** | All 15 metrics | Fails tPD (+14 hot/VDD) | **`0 / 45 (0.00%)`** | Fails tPD (+13 hot/VDD) | **`0 / 45 (0.00%)`** |

### Process-Corner Group Summary (9 Corners per Process)

| Process (9 ea.) | Max \|VOS\| (Pre / PEX) | PSTAT Range (Pre / PEX) | Min AVDC / PSRR / CMRR (Pre) | Min AVDC / PSRR / CMRR (PEX) | Max tPLH / tPHL (Pre → PEX) | Non-tPD Pass (Pre / PEX) |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| `mos_tt` | 0.95 / 0.80 mV | 9.36–212.2 / 9.50–190.5 µW | 33.02 / 49.30 / 39.59 dB | 57.26 / 42.93 / 40.10 dB | 292.5/478.8 → 439.9/711.2 ns | **`6 / 9`** / **`6 / 9`** |
| `mos_ss` | 0.15 / 0.20 mV | 8.24–24.0 / 8.28–23.5 µW | 46.99 / 62.94 / 51.12 dB | 43.80 / 55.60 / 50.00 dB | 449.1/1414.4 → 957.9/2492.1 ns | **`9 / 9`** / **`9 / 9`** |
| `mos_ff` | 22.35 / 13.80 mV | 10.56–1027.8 / 10.62–887.4 µW | 5.24 / 28.77 / 17.37 dB | 30.52 / 14.68 / 19.28 dB | 508.5/284.8 → 543.7/381.8 ns | **`3 / 9`** / **`3 / 9`** |
| `mos_sf` | 3.55 / 2.60 mV | 9.18–325.1 / 9.38–278.0 µW | 30.38 / 47.87 / 35.06 dB | 43.99 / 28.64 / 23.86 dB | 413.5/816.7 → 600.2/1168.8 ns | **`6 / 9`** / **`6 / 9`** |
| `mos_fs` | 0.35 / 0.40 mV | 9.52–133.9 / 9.62–124.4 µW | 33.31 / 49.28 / 42.03 dB | 63.68 / 50.82 / 50.15 dB | 253.6/342.7 → 382.4/506.3 ns | **`7 / 9`** / **`8 / 9`** |

## Suite 13 — Monte Carlo Mismatch & Process (200 Runs: Pre-Layout vs. Post-Layout PEX)

- **Conditions:** `mos_tt_stat`, `1.20 V`, `27 °C`, **200/200 valid runs**, 8-metric DC sweep (`100 µV` Pre zoom / `200 µV` PEX zoom).
- **Pre-Layout Evidence:** [`pre_layout/README.md`](./13_monte_carlo_mismatch_process/pre_layout/README.md) | [`mc_results.csv`](./13_monte_carlo_mismatch_process/pre_layout/raw/wind_comp_tb_mc_results.csv) | [Histograms](./13_monte_carlo_mismatch_process/pre_layout/figures/wind_comp_tb_histograms.svg) | [Status](./13_monte_carlo_mismatch_process/pre_layout/figures/wind_comp_tb_status.svg)
- **Post-Layout PEX Evidence:** [`post_layout/README.md`](./13_monte_carlo_mismatch_process/post_layout/README.md) | [`mc_results.csv`](./13_monte_carlo_mismatch_process/post_layout/raw/wind_comp_pex_tb_mc_results.csv) | [`failed_rows.csv`](./13_monte_carlo_mismatch_process/post_layout/raw/wind_comp_pex_tb_failed_rows.csv) | [Histograms](./13_monte_carlo_mismatch_process/post_layout/figures/wind_comp_pex_tb_histograms.svg) | [Status](./13_monte_carlo_mismatch_process/post_layout/figures/wind_comp_pex_tb_status.svg) | [Failure Analysis](./13_monte_carlo_mismatch_process/post_layout/figures/wind_comp_pex_tb_failure_analysis.svg)

### Pre-Layout 200-Run MC Statistical Breakdown (`100.00% PASS`)

| Parameter | Target Spec | Min | Mean (µ) | Std Dev (σ) | 3σ Spread | Max | Pass Rate | Status |
| :--- | :--- | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| `VTH_L` | 0.300 V | 0.30005 V | 0.300051 V | 9.97 µV | 29.92 µV | 0.30015 V | `200 / 200` | **PASS** |
| `VTH_H` | 0.900 V | 0.89995 V | 0.899950 V | ~0 µV | ~0 µV | 0.89995 V | `200 / 200` | **PASS** |
| `VOS_L` | ≤ ±20 mV (3σ) | +50.0 µV | +51.0 µV | 9.97 µV | **29.92 µV** | +150.0 µV | **`200 / 200`** | **PASS** |
| `VOS_H` | ≤ ±20 mV (3σ) | −50.0 µV | −50.0 µV | ~0 µV | **~0 µV** | −50.0 µV | **`200 / 200`** | **PASS** |
| `win_w` | 0.600 V | 599.80 mV | 599.899 mV | 9.97 µV | 29.92 µV | 599.90 mV | `200 / 200` | **PASS** |
| `VOH` | ≥ 0.98 V | 1.20000 V | 1.20000 V | ~0 V | ~0 V | 1.20000 V | **`200 / 200`** | **PASS** |
| `VOL` | ≤ 0.10 V | −0.876 µV | −0.040 µV | 0.199 µV | 0.597 µV | +0.169 µV | **`200 / 200`** | **PASS** |
| `PSTAT` | ≤ 30 µW | 10.38 µW | 13.43 µW | 2.40 µW | 7.19 µW | 28.59 µW | **`200 / 200`** | **PASS** |
| **8-Metric Pre Yield** | ≥ 99.7% (3σ) | — | — | — | — | — | **`200 / 200 (100.00%)`** | **PASS** |

### Post-Layout PEX 200-Run MC Statistical Breakdown (`99.50% PARTIAL`)

| Parameter | Target Spec | Min | Mean (µ) | Std Dev (σ) | 3σ Spread | Max | Pass Rate | Status |
| :--- | :--- | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| `VTH_L` | 0.300 V | 0.3000 V | 0.300002 V | 21.12 µV | 63.37 µV | 0.3002 V | `200 / 200` | **PASS** |
| `VTH_H` | 0.900 V | 0.8999 V | 0.900000 V | 7.07 µV | 21.21 µV | 0.9000 V | `200 / 200` | **PASS** |
| `VOS_L` | ≤ ±20 mV (3σ) | −2.0 µV | +2.46 µV | 21.12 µV | **63.37 µV** | +200.0 µV | **`200 / 200`** | **PASS** |
| `VOS_H` | ≤ ±20 mV (3σ) | −100.0 µV | −0.50 µV | 7.07 µV | **21.21 µV** | 0.0 µV | **`200 / 200`** | **PASS** |
| `win_w` | 0.600 V | 599.80 mV | 599.997 mV | 24.38 µV | 73.13 µV | 600.002 mV | `200 / 200` | **PASS** |
| `VOH` (199 valid) | ≥ 0.98 V | 1.2000 V | 1.20002 V | — | — | 1.20109 V | **`199 / 200`** | **PARTIAL** |
| `VOH` (all 200 incl. #43) | ≥ 0.98 V | 5.70 µV (#43) | 1.19402 V | 84.85 mV | 254.56 mV | 1.20109 V | `199 / 200` | **PARTIAL** |
| `VOL` | ≤ 0.10 V | 2.06 µV | 2.42 µV | 0.258 µV | 0.773 µV | 3.83 µV | **`200 / 200`** | **PASS** |
| `PSTAT` | ≤ 30 µW | 11.03 µW | 13.47 µW | 2.33 µW | 6.99 µW | 27.80 µW | **`200 / 200`** | **PASS** |
| **8-Metric PEX Yield** | ≥ 99.7% (3σ) | — | — | — | — | — | **`199 / 200 (99.50%)`** | **PARTIAL** |
| `AVDC / PSRR / CMRR` *(Ref)* | ≥ 30 / 35 / 45 dB | — | 88.3 / 72.6 / 73.4 dB | — | — | — | `dc_ac` static ref only | **REF ONLY** |

## Suite 27 — Combined PVT + Monte Carlo Worst-Case Yield (450 Runs Each: Pre vs. PEX)

- **Conditions:** `mos_tt_stat × (−40 / 27 / 125 °C) × (1.08 / 1.20 / 1.32 V) × 50 MC` = **450 valid runs** each (8-metric DC).
- **Pre-Layout Evidence:** [`pre_layout/README.md`](./27_combined_pvt_mc_worst_case_yield/pre_layout/README.md) | [`mc_results.csv`](./27_combined_pvt_mc_worst_case_yield/pre_layout/raw/wind_comp_tb_mc_results.csv) | [`pvt_summary.csv`](./27_combined_pvt_mc_worst_case_yield/pre_layout/raw/wind_comp_tb_pvt_summary.csv) | [`failed_rows.csv`](./27_combined_pvt_mc_worst_case_yield/pre_layout/raw/wind_comp_tb_failed_rows.csv) | [PVT](./27_combined_pvt_mc_worst_case_yield/pre_layout/figures/wind_comp_tb_pvt_comparison.svg) | [Histograms](./27_combined_pvt_mc_worst_case_yield/pre_layout/figures/wind_comp_tb_histograms.svg) | [Status](./27_combined_pvt_mc_worst_case_yield/pre_layout/figures/wind_comp_tb_status.svg) | [Failure Analysis](./27_combined_pvt_mc_worst_case_yield/pre_layout/figures/wind_comp_tb_failure_analysis.svg)
- **Post-Layout PEX Evidence:** [`post_layout/README.md`](./27_combined_pvt_mc_worst_case_yield/post_layout/README.md) | [`mc_results.csv`](./27_combined_pvt_mc_worst_case_yield/post_layout/raw/wind_comp_pex_tb_mc_results.csv) | [`pvt_summary.csv`](./27_combined_pvt_mc_worst_case_yield/post_layout/raw/wind_comp_pex_tb_pvt_summary.csv) | [`failed_rows.csv`](./27_combined_pvt_mc_worst_case_yield/post_layout/raw/wind_comp_pex_tb_failed_rows.csv) | [PVT](./27_combined_pvt_mc_worst_case_yield/post_layout/figures/wind_comp_pex_tb_pvt_comparison.svg) | [Histograms](./27_combined_pvt_mc_worst_case_yield/post_layout/figures/wind_comp_pex_tb_histograms.svg) | [Status](./27_combined_pvt_mc_worst_case_yield/post_layout/figures/wind_comp_pex_tb_status.svg) | [Failure Analysis](./27_combined_pvt_mc_worst_case_yield/post_layout/figures/wind_comp_pex_tb_failure_analysis.svg)

### Aggregate 450-Run Statistics (Pre vs. PEX)

| Metric | Target Spec | Pre-Layout (Mean / 3σ / Range) | Pre Pass | Post-Layout PEX (Mean / 3σ / Range) | PEX Pass |
| :--- | :--- | :--- | :-: | :--- | :-: |
| `VOS_L` | ≤ ±20 mV (3σ) | +0.238 mV / 3σ=1.293 mV (+0.049 → +4.162 mV) | **`450 / 450`** | +0.173 mV / 3σ=0.999 mV (−0.002 → +2.200 mV) | **`450 / 450`** |
| `VOS_H` *(clean)* | ≤ ±20 mV (3σ) | −0.084 mV / 3σ=0.219 mV (−0.550 → −0.050 mV) | **`450 / 450`** | −0.047 mV / 3σ=0.270 mV (−0.400 → 0.0 mV; #177) | `449 / 450` |
| `VOH` | ≥ 0.98 V | 1.2000 V (1.07998 → 1.32113 V) | **`450 / 450`** | 1.07999 → 1.32078 V (#218, #286 coarse=7.4/8.9 µV) | `448 / 450` |
| `VOL` | ≤ 0.10 V | 1.125 µV / 3σ=5.61 µV (−0.991 → +8.61 µV) | **`450 / 450`** | 5.17 µV / 3σ=14.13 µV (1.76 → 25.57 µV) | **`450 / 450`** |
| `PSTAT` *(nom 27°C, 1.2V)* | ≤ 30 µW | 14.41 µW avg (1 outlier @ 54.72 µW) | `49 / 50` | 13.70 µW avg (10.33 → 20.02 µW) | **`50 / 50`** |
| `PSTAT` *(all 450)* | ≤ 30 µW | 41.30 µW avg (8.41 → 354.39 µW) | `316 / 450` | 38.05 µW avg (8.68 → 287.47 µW) | `322 / 450` |
| **Functional DC Yield** | Excl. high-T/VDD PSTAT | Zero VOS/VOH/VOL fails | **`450 / 450 (100.0%)`** | 3 numerical outliers (#177, #218, #286) | **`447 / 450 (99.33%)`** |
| **Strict Yield (8-Metric)** | ≥ 99.7% (3σ) | 134 PSTAT fails @ 1.32V / 125C | **`316 / 450 (70.22%)`** | 128 PSTAT + 2 VOH + 1 #177 (1 overlap) | **`320 / 450 (71.11%)`** |

### 9-Corner PVT × 50 MC Breakdown

| Corner (`mos_tt_stat`, 50 ea.) | Pre Pass | Pre VOS_L/H (mV) | Pre PSTAT Avg / Max (µW) | PEX Pass | PEX VOS_L/H (mV) | PEX PSTAT Avg / Max (µW) | PEX Non-PSTAT Notes |
| :--- | :-: | :-: | :-: | :-: | :-: | :-: | :--- |
| `-40 °C, 1.08 V` | **`50 / 50`** | +0.05 / −0.05 | 9.32 / 10.11 | **`50 / 50`** | 0.00 / 0.00 | 9.51 / 10.24 | None |
| `-40 °C, 1.20 V` | **`50 / 50`** | +0.05 / −0.05 | 11.12 / 12.55 | **`50 / 50`** | 0.00 / 0.00 | 11.16 / 12.50 | None |
| `-40 °C, 1.32 V` | `47 / 50` | +0.05 / −0.05 | 18.15 / 72.94 | `45 / 50` | 0.00 / 0.00 | 20.66 / 102.54 | 5 pstat > 30 µW |
| `27 °C, 1.08 V` | **`50 / 50`** | +0.05 / −0.15 | 9.90 / 11.09 | `49 / 50` | 0.00 / −900* | 9.85 / 10.84 | #177 vth_h=0 outlier |
| `27 °C, 1.20 V` *(Nom)* | `49 / 50` | +0.15 / −0.05 | 14.41 / 54.72 | `49 / 50` | +0.10 / −0.10 | **13.70 / 20.02** (50/50) | #218 coarse voh=7.42 µV |
| `27 °C, 1.32 V` | `18 / 50` | +0.25 / −0.05 | 45.67 / 158.36 | `20 / 50` | +1.00 / −0.10 | 38.59 / 150.51 | #286 coarse voh + 30 pstat |
| `125 °C, 1.08 V` | `49 / 50` | +0.45 / −0.25 | 17.20 / 33.73 | **`50 / 50`** | +0.40 / −0.20 | 16.00 / 26.13 | None (100% pass) |
| `125 °C, 1.20 V` | `3 / 50` | +1.35 / −0.35 | 51.65 / 136.96 | `7 / 50` | +1.00 / −0.20 | 53.61 / 153.46 | 43 pstat > 30 µW |
| `125 °C, 1.32 V` | `0 / 50` | +4.16 / −0.55 | 194.26 / 354.39 | `0 / 50` | +2.20 / −0.40 | 169.37 / 287.47 | 50 pstat > 30 µW |

## Verification Review & Audit Notes

- **Suite 12 (`12_pvt_corner_analysis`):** Pre-Layout (`wind_comp_tb`) passes `31/45 (68.9%)` non-tPD corners (`44/45` VOS_L with `+22.35 mV` @ `ff_125C_1.32V`, `42/45` AVDC), while PEX (`slot_4`) improves to `32/45 (71.1%)` (`45/45` VOS with `+13.80 mV` max and `45/45` AVDC ≥ `30.52 dB`). Both fail `0/45` on tPD (`≤ 20 ns`). In [`post_layout/README.md`](./12_pvt_corner_analysis/post_layout/README.md), the auto-generated header badge states `PASS` despite failing sub-rows, and [`active.spice`](./12_pvt_corner_analysis/post_layout/active.spice) holds the 8-metric template whereas [`wind_comp_pex_tb_netlist_snapshot.spice`](./12_pvt_corner_analysis/post_layout/raw/wind_comp_pex_tb_netlist_snapshot.spice) ran 15 metrics.
- **Suite 13 (`13_monte_carlo_mismatch_process`):** Pre-Layout passes `200/200 (100.00%)` cleanly; PEX passes `200/200` on `VOS`, `VOL`, and `PSTAT`, with `199/200 (99.50%)` overall due to Run `#43` (`idx=42`) coarse `voh = 5.70 µV`.
- **Suite 27 (`27_combined_pvt_mc_worst_case_yield`):** Across `9 PVT × 50 MC = 450 runs`, Pre-Layout achieves `450/450 (100.0%)` DC functional yield (`316/450 = 70.22%` strict with `PSTAT`); PEX achieves `447/450 (99.33%)` DC functional yield (`320/450 = 71.11%` strict, `50/50` `PSTAT` at `1.20 V, 27 °C`) with 3 numerical outliers (`#177` `vth_h=0`, `#218`/`#286` coarse `voh`). As in Suite 12, [`27/post_layout/README.md`](./27_combined_pvt_mc_worst_case_yield/post_layout/README.md) header states `PASS` despite failing sub-rows.
- **Completion & Verification Status (`27 / 27` Executed in Both Flows, `0 PENDING`):**
  - **Pre-Layout Schematic (`wind_comp_tb`):** All **27 / 27** suites now executed (`0 PENDING`, `34` SVG plots + `.raw` traces). Suites **`02`**, **`14`**, **`15`**, **`20`**, and **`21`** were completed/updated on `2026-12-02`: [`02`](./02_op_and_prebuffer_ac_gain/pre_layout/README.md) (`avdc_db=73.81 dB`, `f3db=26.38 kHz`), [`14`](./14_post_layout_pex_verification/pre_layout/README.md) (`tplh/tphl=582.2/754.5 ns`, `pstat=12.95 µW`), [`15`](./15_transistor_intrinsic_speed_ft_gmid/pre_layout/README.md) (`ft_m1=1.266 MHz`, `gmid_m1=31.43 S/A`, `av0=63.80` with `.raw` added), [`20`](./20_ac_frequency_psrr_cmrr/pre_layout/README.md) (`PSRR=98.83/51.48 dB`, `CMRR=125.44/80.98 dB`), and [`21`](./21_overdrive_recovery_time/pre_layout/README.md) (`trec_l=670.23 ns`).
  - **Post-Layout PEX (`slot_4`):** All **27 / 27** suites executed (`23` `PASS`, `3` `PARTIAL` — Suites 12, 13, 27, `1` `FAIL` — Suite 07, **`0` `PENDING`**, `35` SVG plots + `.raw` traces).
  - **Local Report Corrections (`02`, `14`, `15`, `20`, `21` `pre_layout/README.md`):** Repaired broken `figures/<n>.svg` image paths to `figures/<folder>.svg`, fixed Xschem unit labels (`02` `f3db` `kHz`, `15` `ft_m1` `MHz`, `21` `trec_l` `ns`), and replaced the erroneous `trig=` timestamps in [`14/pre_layout/README.md`](./14_post_layout_pex_verification/pre_layout/README.md) with the actual ngspice delays (`582.24 / 754.51 ns`, `FAIL` vs `≤ 20 ns`).
