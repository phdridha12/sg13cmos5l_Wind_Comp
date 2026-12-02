# 27_combined_pvt_mc_worst_case_yield — Pre-Layout Schematic Verification (`wind_comp_tb`)

**Combined PVT + Monte Carlo Worst-Case Yield (`dc_only` 8-Metric Sweep)**

| Field | Value |
| :--- | :--- |
| **Design / Block** | `WINCOMP` (`wind_comp` / `comparator` / `sg13g2_and2_2`) |
| **PDK Target** | IHP SG13CMOS5L (`130 nm`, `1.2 V`) |
| **Testbench Netlist** | `wind_comp_tb` (Pre-Layout Schematic) |
| **Execution Engine** | `ngspice_parallel_mc.py` (`6` workers, `nr_mc_sims = 50`) |
| **PVT × MC Matrix** | `mos_tt_stat` × `3` temps (`-40, 27, 125 °C`) × `3` supplies (`1.08, 1.2, 1.32 V`) × `50` MC = **450 runs** |
| **Run Window / Runtime** | `2026-12-02 10:38:57` → `10:44:15` (**`5 min 18 sec`**) |
| **Simulation Integrity** | **`450 / 450` valid, `0` skipped** |
| **Overall Yield** | **`316 / 450` (`70.22%`)** strict (`pstat ≤ 30 µW` at all PVT) · **`450 / 450` (`100.00%`)** pass `VOS`, `VOH`, `VOL` |
| **Overall Status** | `FAIL` |

---

## 1. Measured Results Summary (Studio Table)

| Parameter | Target Spec | Measured Value | Unit | Status |
| :--- | :--- | :--- | :-: | :-: |
| `VOS (worst-case 3σ)` | `≤ ±20` across PVT × MC | **`1.29 (3σ) / +4.16 max (-0.55 vos_h)`** | mV | PASS |
| `VOH / VOL` | `VOH ≥ 0.98 / VOL ≤ 0.10` | **`1.080 / 0.000009`** | V | PASS |
| `PSTAT` | `≤ 30` *(Spec @ `1.2 V, 27 °C`)* | **`354.4 max (49/50 PASS @ 1.2V/27C: 14.41 avg)`** | µW | FAIL |
| `AVDC / PSRR / CMRR` | `≥ 30 / ≥ 35 / ≥ 45` | `See Pre_layout/sim_12 (dc_only 8-metric run)` | dB | PENDING |
| `Pass Rate / Yield` | `≥ 99.7% (3σ)` | **`70.22 (316 / 450 strict; 100% DC w/o pstat)`** | % | FAIL |

---

## 2. Per-Corner Pass / Fail Breakdown (`50` MC Runs Each)

| PVT Corner (`mos_tt_stat`) | Passed | Pass Rate | `vos_l` Max (mV) | `vos_h` Min (mV) | `pstat` Mean / Max (µW) | Failure Breakdown |
| :--- | :-: | :-: | :-: | :-: | :-: | :--- |
| **`-40 °C, 1.08 V`** | **50 / 50** | **100.0%** | `+0.05` | `-0.05` | `9.32 / 10.11` | None |
| **`-40 °C, 1.20 V`** | **50 / 50** | **100.0%** | `+0.05` | `-0.05` | `11.12 / 12.55` | None |
| **`-40 °C, 1.32 V`** | `47 / 50` | `94.0%` | `+0.05` | `-0.05` | `18.15 / 72.94` | `3` `pstat > 30 µW` |
| **`27 °C, 1.08 V`** | **50 / 50** | **100.0%** | `+0.05` | `-0.15` | `9.90 / 11.09` | None |
| **`27 °C, 1.20 V`** *(Nom)* | `49 / 50` | `98.0%` | `+0.15` | `-0.05` | **`14.41 / 54.72`** | `1` `pstat > 30 µW` (`54.72 µW`) |
| **`27 °C, 1.32 V`** | `18 / 50` | `36.0%` | `+0.25` | `-0.05` | `45.67 / 158.36` | `32` `pstat > 30 µW` |
| **`125 °C, 1.08 V`** | `49 / 50` | `98.0%` | `+0.45` | `-0.25` | `17.20 / 33.73` | `1` `pstat > 30 µW` (`33.73 µW`) |
| **`125 °C, 1.20 V`** | `3 / 50` | `6.0%` | `+1.35` | `-0.35` | `51.65 / 136.96` | `47` `pstat > 30 µW` |
| **`125 °C, 1.32 V`** | `0 / 50` | `0.0%` | **`+4.16`** | **`-0.55`** | `194.26 / 354.39` | `50` `pstat > 30 µW` |

---

## 3. Aggregate Metric Statistics Across All `450` Runs

| Metric | Target Spec | Mean (µ) | Std (σ) | 3σ / Spread | Min → Max | Pass Rate |
| :--- | :--- | :--- | :--- | :--- | :--- | :-: |
| `vos_l` | `≤ ±20 mV` | `+0.238 mV` | `0.430 mV` | **`3σ = 1.291 mV`** | `+0.049 → +4.162 mV` | **450 / 450 (100%)** |
| `vos_h` | `≤ ±20 mV` | `-0.084 mV` | `0.073 mV` | **`3σ = 0.219 mV`** | `-0.550 → -0.050 mV` | **450 / 450 (100%)** |
| `voh` | `≥ 0.98 V` | `1.20000 V` | `0.098 V` | Rail tracking (`1.08 / 1.2 / 1.32 V`) | `1.07998 → 1.32113 V` | **450 / 450 (100%)** |
| `vol` | `≤ 0.10 V` | `1.125 µV` | `1.869 µV` | `3σ = 5.608 µV` | `-0.991 → +8.608 µV` | **450 / 450 (100%)** |
| `pstat` | `≤ 30 µW` *(Spec @ `1.2V, 27°C`)* | `41.30 µW` | `61.49 µW` | `14.41 µW` mean @ `1.2V, 27°C` | `8.41 → 354.39 µW` | **316 / 450** *(49/50 @ 1.2V, 27°C)* |

---

## 4. Engineering Notes

- **100% Functional DC Switching Across All `450` PVT × MC Runs:** Zero `vos_l`, `vos_h`, `voh`, or `vol` failures occurred anywhere across `-40..125 °C` and `1.08..1.32 V` (unlike PEX `sim_27_dc_voh_vol_8matrix`, pre-layout had zero coarse `5m` numerical outliers because `2m` step + `100u` fine zoom cleanly tracked every transition).
- **`PSTAT` Sensitivity:** All `134` row failures are exclusively `pstat > 30 µW`, overwhelmingly concentrated at `1.32 V` and `125 °C, 1.2 V`, with `1` extreme tail sample at `27 °C, 1.2 V` (`54.72 µW`) and `1` at `125 °C, 1.08 V` (`33.73 µW`).

---

## 5. Artifacts & Data Files

- [wind_comp_tb_netlist_snapshot.spice](raw/wind_comp_tb_netlist_snapshot.spice) — Exact netlist executed (`dc_only`: `2m` coarse DC + `100u` `vth_l_fine`/`vth_h_fine` zoom)
- [wind_comp_tb_pvt_summary.csv](raw/wind_comp_tb_pvt_summary.csv) — 9-corner statistical summary CSV
- [wind_comp_tb_mc_results.csv](raw/wind_comp_tb_mc_results.csv) — All 450 MC×PVT run rows
- [wind_comp_tb_failed_rows.csv](raw/wind_comp_tb_failed_rows.csv) — 134 `pstat`-flagged rows

---

## 6. Result Figures

### PVT × MC Corner Comparison
![PVT MC Comparison](figures/wind_comp_tb_pvt_comparison.svg)

### Pass/Fail Status Matrix
![PVT MC Status](figures/wind_comp_tb_status.svg)

### Metric Histograms
![PVT MC Histograms](figures/wind_comp_tb_histograms.svg)

### Failure Analysis
![PVT MC Failure Analysis](figures/wind_comp_tb_failure_analysis.svg)
