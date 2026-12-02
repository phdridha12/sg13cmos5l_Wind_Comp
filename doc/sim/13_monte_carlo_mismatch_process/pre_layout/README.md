# 13_monte_carlo_mismatch_process — Pre-Layout Schematic Verification (`wind_comp_tb`)

**Monte Carlo (MC — Process + Mismatch, `dc_only` 8-Metric Sweep)**

| Field | Value |
| :--- | :--- |
| **Design / Block** | `WINCOMP` (`wind_comp` / `comparator` / `sg13g2_and2_2`) |
| **PDK Target** | IHP SG13CMOS5L (`130 nm`, `1.2 V`) |
| **Testbench Netlist** | `wind_comp_tb` (Pre-Layout Schematic) |
| **Execution Engine** | `ngspice_parallel_mc.py` (`6` workers, `nr_mc_sims = 200`) |
| **Corner / Conditions** | `mos_tt_stat` · `27 °C` · `VDD = 1.2 V` |
| **Run Window / Runtime** | `2026-12-01 18:48:50` → `18:51:09` (**`2 min 19 sec`**) |
| **Simulation Integrity** | **`200 / 200` valid, `0` skipped** |
| **Overall Pass Rate** | **`200 / 200` (`100.00%` yield)** |
| **Overall Status** | `PASS` |

---

## 1. Measured Results Summary (Studio Table)

| Parameter | Target Spec | Measured Value | Unit | Status |
| :--- | :--- | :--- | :-: | :-: |
| `VOS (µ / 3σ)` | `3σ ≤ ±20` | **`+0.051 / 0.030 (vos_h -0.050 / ~0)`** | mV | PASS |
| `VOH / VOL` | `VOH ≥ 0.98 / VOL ≤ 0.10` | **`1.2000 / 0.0000009`** | V | PASS |
| `PSTAT` | `≤ 30` | **`13.43 mean / 28.59 max`** | µW | PASS |
| `AVDC / PSRR / CMRR` | `≥ 30 / ≥ 35 / ≥ 45` | `See Pre_layout/sim_12 (dc_only 8-metric run)` | dB | PENDING |
| `Pass Rate / Yield` | `≥ 99.7% (200+ runs)` | **`100.00 (200 / 200)`** | % | PASS |

---

## 2. Full Monte Carlo Statistical Breakdown (`200` Runs)

| Metric | Target Spec | Mean (µ) | Std (σ) | 3σ / Bound | Min → Max | Pass Rate | Verdict |
| :--- | :--- | :--- | :--- | :--- | :--- | :-: | :-: |
| `vth_l` | `≈ 0.300 V` | `0.300051 V` | `0.00995 mV` | `3σ = 0.030 mV` | `0.30005 → 0.30015 V` | `200 / 200` | PASS |
| `vth_h` | `≈ 0.900 V` | `0.899950 V` | `~0 mV` | `~0 mV` | `0.89995 → 0.89995 V` | `200 / 200` | PASS |
| `vos_l` | `3σ ≤ ±20 mV` | `+0.051 mV` | `0.00995 mV` | **`3σ = 0.030 mV`** | `+0.050 → +0.150 mV` | **`200 / 200`** | PASS |
| `vos_h` | `3σ ≤ ±20 mV` | `-0.050 mV` | `~0 mV` | **`~0 mV`** | `-0.050 → -0.050 mV` | **`200 / 200`** | PASS |
| `win_w` | `≈ 0.600 V` | `0.599899 V` | `0.00995 mV` | `3σ = 0.030 mV` | `0.59980 → 0.59990 V` | `200 / 200` | PASS |
| `voh` | `≥ 0.98 V` | `1.20000 V` | `~0 V` | `~0 V` | `1.2000 → 1.2000 V` | **`200 / 200`** | PASS |
| `vol` | `≤ 0.10 V` | `-0.040 µV` | `0.199 µV` | `3σ = 0.596 µV` | `-0.876 → +0.169 µV` | **`200 / 200`** | PASS |
| `pstat` | `≤ 30 µW` | **`13.43 µW`** | `2.39 µW` | **`µ + 3σ = 20.60 µW`** | `10.38 → 28.59 µW` | **`200 / 200`** | PASS |

---

## 3. Engineering Notes

- **100% Yield (`200 / 200`):** Every DC threshold, rail swing, and quiescent power check passed with zero failures (`failed_rows.csv` was not emitted because zero rows failed).
- **Tight Offset & Power Control:** Using `100u` fine zooms (`vth_l_fine`, `vth_h_fine`), `|VOS| max` is `0.150 mV` (`3σ = 0.030 mV`), well below `±20 mV`. `PSTAT` averages `13.43 µW` (`µ + 3σ = 20.60 µW`, max `28.59 µW`), comfortably meeting the `15 µW Typ / 30 µW Max` specification at `1.2 V, 27 °C`.
- **Pre- vs. Post-Layout Comparison:** Pre-layout achieved `200 / 200` (`100%`) cleanly in `2 min 19 sec`, whereas PEX (`sim_13_dc_voh_vol_8matrix`, `25 min 10 sec`) had `199 / 200` due to one coarse `5m` `voh` numerical outlier (Row 43).

---

## 4. Artifacts & Data Files

- [wind_comp_tb_netlist_snapshot.spice](raw/wind_comp_tb_netlist_snapshot.spice) — Exact netlist executed (`dc_only`: `2m` coarse DC + `100u` `vth_l_fine`/`vth_h_fine` zoom)
- [wind_comp_tb_pvt_summary.csv](raw/wind_comp_tb_pvt_summary.csv) — Statistical summary across all 200 MC runs
- [wind_comp_tb_mc_results.csv](raw/wind_comp_tb_mc_results.csv) — Per-run MC table (200 rows, 100% `PASSED`)

---

## 5. Result Figures

### Monte Carlo Histograms
![MC Histograms](figures/wind_comp_tb_histograms.svg)

### Pass/Fail Status
![MC Status](figures/wind_comp_tb_status.svg)
