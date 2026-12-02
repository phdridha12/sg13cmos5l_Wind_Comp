# 12_pvt_corner_analysis — Pre-Layout Schematic Verification (`wind_comp_tb`)

**PVT Corner Analysis (Process, Supply, Temperature — All-in-One 15 Metrics)**

| Field | Value |
| :--- | :--- |
| **Design / Block** | `WINCOMP` (`wind_comp` / `comparator` / `sg13g2_and2_2`) |
| **PDK Target** | IHP SG13CMOS5L (`130 nm`, `1.2 V`) |
| **Testbench Netlist** | `wind_comp_tb` (Pre-Layout Schematic, `pre_node = xcomp1.x2.net1`) |
| **Execution Engine** | `ngspice_parallel_mc.py` (`6` workers, `nr_mc_sims = 1`) |
| **PVT Matrix** | `5` process (`mos_tt, mos_ss, mos_ff, mos_sf, mos_fs`) × `3` temps (`-40, 27, 125 °C`) × `3` supplies (`1.08, 1.2, 1.32 V`) = **45 corners** |
| **Run Window / Runtime** | `2026-12-01 18:19:03` → `18:25:08` (**`6 min 05 sec`**) |
| **Simulation Integrity** | **`45 / 45` valid, `0` skipped** |
| **Overall Pass Rate** | **`0 / 45` (`0.00%`)** strict all-15 · **`31 / 45` (`68.89%`)** pass all non-`tPD` checks |
| **Overall Status** | `FAIL` |

---

## 1. Measured Results Summary (Studio Table)

| Parameter | Target Spec | Measured Value | Unit | Status |
| :--- | :--- | :--- | :-: | :-: |
| `VOS (worst vos_l / vos_h)` | `≤ ±20` across 45 PVT corners | **`+22.35 / -5.45 (+0.05 / -0.05 nom)`** | mV | FAIL |
| `VOH / VOL` | `VOH ≥ 0.98 / VOL ≤ 0.10` | **`1.080 / 0.000018`** | V | PASS |
| `PSTAT` | `≤ 30` *(Typ @ `1.2 V, 27 °C`)* | **`1027.8 max (12.95 nom)`** | µW | FAIL |
| `AVDC / PSRR / CMRR` | `≥ 30 / ≥ 35 / ≥ 45` | **`5.24 / 28.77 / 17.37 (57.84 / 74.67 / 63.91 nom)`** | dB | FAIL |
| `tPD / tR / tF (worst)` | `tPD ≤ 20 / tR,tF ≤ 3` | **`508.5 tplh / 1414.4 tphl / 1.27 tr / 0.73 tf (254 / 373 nom)`** | ns | FAIL |
| `Pass Rate / Yield` | `100% (45 / 45 corners)` | **`0.00 (0 / 45 all-15; 31 / 45 w/o tPD)`** | % | FAIL |

---

## 2. Full 15-Metric PVT Corner Breakdown

| Metric | Target Limit | Nominal (`mos_tt_27C_1.2V`) | Worst-Case / 45-PVT Range | Pass Count | Verdict |
| :--- | :--- | :--- | :--- | :-: | :-: |
| `vth_l` | `≈ 0.300 V` | `0.30005 V` | `0.30005 → 0.32235 V` | `45 / 45` | INFO |
| `vth_h` | `≈ 0.900 V` | `0.89995 V` | `0.89455 → 0.89995 V` | `45 / 45` | INFO |
| `vos_l` | `≤ ±20 mV` | `+0.05 mV` | `+0.05 → +22.35 mV` (`mos_ff_125C_1.32V`) | `44 / 45` | FAIL (`1`) |
| `vos_h` | `≤ ±20 mV` | `-0.05 mV` | `-5.45 mV` (`mos_ff_125C_1.32V`) `→ -0.05 mV` | `45 / 45` | PASS |
| `win_w` | `≈ 0.600 V` | `0.5999 V` | `0.5722 → 0.5999 V` | `45 / 45` | INFO |
| `voh` | `≥ 0.98 V` (`VDD − 0.1`) | `1.2000 V` | `1.07999 → 1.32071 V` | `45 / 45` | PASS |
| `vol` | `≤ 0.10 V` | `-0.03 µV` | `-0.51 µV → +18.32 µV` | `45 / 45` | PASS |
| `pstat` | `≤ 30 µW` | `12.95 µW` | `8.24 µW → 1027.75 µW` (`mos_ff_125C_1.32V`) | `31 / 45` | FAIL (`14`) |
| `avdc_db` | `≥ 30 dB` | `57.84 dB` | `5.24 dB` (`mos_ff_125C_1.32V`) `→ 73.62 dB` | `42 / 45` | FAIL (`3`) |
| `psrr_1k` | `≥ 35 dB` | `74.67 dB` | `28.77 dB` (`mos_ff_125C_1.32V`) `→ 94.69 dB` | `43 / 45` | FAIL (`2`) |
| `cmrr_1k` | `≥ 45 dB` | `63.91 dB` | `17.37 dB` (`mos_ff_125C_1.32V`) `→ 96.40 dB` | `38 / 45` | FAIL (`7`) |
| `tplh` | `≤ 20 ns` | `254.1 ns` | `194.0 ns` (`ff, -40°C, 1.08V`) `→ 508.5 ns` (`ff, 125°C, 1.32V`) | `0 / 45` | FAIL (`45`) |
| `tphl` | `≤ 20 ns` | `373.4 ns` | `22.6 ns` (`ff, 125°C, 1.32V`) `→ 1414.4 ns` (`ss, -40°C, 1.08V`) | `0 / 45` | FAIL (`45`) |
| `trise` | `≤ 3.0 ns` | `0.37 ns` | `0.28 ns → 1.27 ns` (`mos_ff_125C_1.32V`) | `45 / 45` | PASS |
| `tfall` | `≤ 3.0 ns` | `0.36 ns` | `0.25 ns → 0.73 ns` (`mos_sf_125C_1.2V`) | `45 / 45` | PASS |

---

## 3. Engineering Notes & Pre- vs. Post-Layout Comparison

- **Nominal corner (`mos_tt_27C_1.2V`):** Passes **13 of 15** checks cleanly (`VOS = ±0.05 mV`, `PSTAT = 12.95 µW`, `AVDC = 57.84 dB`, `PSRR = 74.67 dB`, `CMRR = 63.91 dB`, `trise/tfall = 0.37/0.36 ns`), failing only `tplh/tphl` (`254.1 / 373.4 ns` vs `≤ 20 ns`).
- **Root cause of `tPD > 20 ns`:** Even before layout extraction, `final_stage_ota` sources microamp tail/mirror current (`XM1/XM7 w=1u l=3u`, `XM2/XM4 w=0.15u l=3u`) directly into `x3` (`sg13g2_inv_16`: `W_n = 11.84 µm`, `W_p = 17.92 µm`) alongside long-channel signal devices (`decision_circuit XM2/XM3 l = 10 µm`). Layout parasitics in PEX (`sim_12_all_in_one`) add a further `+62% tplh` (`412.2 ns`) and `+44% tphl` (`538.9 ns`).
- **High-`T` / High-`VDD` limits:** `PSTAT` fails globally on `14` hot / `1.32 V` / `FF` corners (worst `1.03 mW` at `mos_ff_125C_1.32V`), where `mos_ff_125C_1.32V` also exceeds `20 mV` offset (`+22.35 mV`) and drops `AVDC`/`PSRR`/`CMRR` (`5.24 / 28.77 / 17.37 dB`). At the datasheet `1.2 V, 27 °C` condition, `4 / 5` process corners pass `PSTAT ≤ 30 µW` (`mos_ff_27C_1.2V = 94.15 µW` fails).

---

## 4. Artifacts & Data Files

- [wind_comp_tb_netlist_snapshot.spice](raw/wind_comp_tb_netlist_snapshot.spice) — Exact netlist executed (`2m` coarse DC + `100u` zoom + `xcomp1.x2.net1` AC + `tran 500p 10u`, `Vvl ... ac 0`)
- [wind_comp_tb_pvt_summary.csv](raw/wind_comp_tb_pvt_summary.csv) — 45-corner summary CSV
- [wind_comp_tb_mc_results.csv](raw/wind_comp_tb_mc_results.csv) — Per-run CSV with individual pass/fail flags
- [wind_comp_tb_failed_rows.csv](raw/wind_comp_tb_failed_rows.csv) — Detailed failure reasons across all 45 rows

---

## 5. Result Figures

### PVT Corner Comparison
![PVT Comparison](figures/wind_comp_tb_pvt_comparison.svg)

### Pass/Fail Status Matrix
![PVT Status](figures/wind_comp_tb_status.svg)

### Metric Histograms
![PVT Histograms](figures/wind_comp_tb_histograms.svg)

### Failure Analysis
![PVT Failure Analysis](figures/wind_comp_tb_failure_analysis.svg)
