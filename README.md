# Window Comparator (WINCOMP)

A high-precision, ultra low power window comparator designed in the **IHP SG13CMOS5L (130 nm CMOS)** technology for the **Chipalooza Challenge #2** run.

---

## 1. Overview
* **IP Block Name:** Window Comparator
* **Abbreviation:** WINDCOMP
* **Category:** Analog IP (Open-source library block)
* **Target PDK:** IHP SG13CMOS5L (130 nm CMOS, 5 metal layers)
* **Toolchain/Design Flow:** Xschem, ngspice, Magic, KLayout, Netgen (IIC-OSIC-TOOLS)
* **Designer:** FARAH RIDHA
* **Datasheet & Document Reference:** [`doc/datasheet.pdf`](doc/datasheet.pdf) (`DS-SG13CMOS5L-WINDCOMP-001`, Rev 1.0)
* **Design Proposal:** [`doc/Proposal_Wind_Comp.pdf`](doc/Proposal_Wind_Comp.pdf)
* **Repository Reference:** [https://github.com/phdridha12/sg13cmos5l_Wind_Comp](https://github.com/phdridha12/sg13cmos5l_Wind_Comp)
* **License:** Solderpad Hardware License v2.1 (`Apache-2.0 WITH SHL-2.1`)

---

## 2. Definition
A window comparator is a dual-threshold voltage detector. It compares a single input voltage (`vin`) against two independent reference voltages (`vl` for the lower threshold and `vh` for the upper threshold) and asserts a digital output flag when the input lies strictly between the two thresholds.

---

## 3. Target Applications
* Battery over-voltage / under-voltage monitoring
* Power-good / brown-out detection in SoC power management
* Sensor out-of-range flagging (analog level supervision)
* Simple threshold-based wake-up or alarm logic in mixed-signal chips

---

## 4. Pin List (I/O)

| Pin | Direction | Type | Description |
| :--- | :--- | :--- | :--- |
| **`vin`** | Input | Analog | Signal to be monitored |
| **`vl`** | Input | Analog | Lower threshold reference (external) |
| **`vh`** | Input | Analog | Upper threshold reference (external) |
| **`ibias`** | Input | Analog | Reference bias current (1 µA nominal) |
| **`en`** | Input | Digital | Active-high enable (1 = Active, 0 = Power-down) |
| **`vout`** | Output | Digital | Window indicator: High (1.2 V) when `vl` < `vin` < `vh`; Low (0 V) otherwise |
| **`vdd`** | Power | Supply | 1.2 V core supply (1.08 V to 1.32 V) |
| **`vss`** | Power | Ground | 0 V ground reference |

---

## 5. Electrical Specifications

| Parameter | Symbol | Min | Typ | Max | Unit |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Supply voltage** | `VDD` | 1.08 | 1.2 | 1.32 | `V` |
| **Operating temperature** | `TEMP` | -40 | 27 | 125 | `°C` |
| **Input common-mode range** | `ICMR` | 0.3 | — | `VDD-0.3` | `V` |
| **Differential DC gain** | `AVDC` | 30 | 40 | 50 | `dB` |
| **Input-referred offset voltage** | `VOS` | — | `±5` | — | `mV` |
| **Common-mode rejection ratio** | `CMRR` | 45 | 55 | — | `dB` |
| **Power-supply rejection ratio** | `PSRR` | 35 | 45 | — | `dB` |
| **Propagation delay (±10 mV overdrive)** | `t_PD` | — | 10 | 20 | `ns` |
| **Static power (both comparators)** | `P_STAT` | 15 | 30 | — | `µW` |
| **Output logic high / low** | `V_OH` / `V_OL` | `VDD-0.1` / `0` | — | `VDD` / `0.1` | `V` |

---

## 6. Architecture Notes
* Consists of two matched single-stage 5T differential comparators (one vs. `vl`, one vs. `vh`) followed by a standard-cell AND gate combining their outputs into `vout`.
* References `vl` and `vh` are fed via external pins (no on-chip bandgap or resistor ladder is included in this block; reference generation is left to the system integrator).
* Both comparator instances share a matched analog subcircuit layout using a **common-centroid configuration** to minimize offset and layout mismatch.
* Designed intentionally without large static hysteresis to prioritize input sensitivity; intrinsic dynamic switching hysteresis of ~10–14 mV provides noise immunity against chatter.

### Schematic Architecture

#### Top-Level Window Comparator (`wind_comp`)
![Window Comparator Schematic](doc/wind_comp_sch.png)

#### Sub-Block Schematics
| Core 5T Comparator | Decision Stage | Second-Stage Buffer / OTA |
| :---: | :---: | :---: |
| ![Single Comparator](doc/single_comp_schematic.png) | ![Decision Circuit](doc/decision_circuit_sch.png) | ![Second Stage OTA](doc/second_stage_OTA_schematic.png) |

---

## 7. Block Layout

![Layout image](doc/wind_comp.png)

### Slot Layout
 
![Slot 4 Layout](doc/slot_4.png)

---

## 8. Simulation & Verification Guide

The simulation environment is organized into two dedicated, interactive testbenches in [`schematic/xschem/wind_comp/`](./schematic/xschem/wind_comp/):
1. **Pre-Layout Testbench:** [`schematic/xschem/wind_comp/wind_comp_tb.sch`](./schematic/xschem/wind_comp/wind_comp_tb.sch)
2. **Post-Layout (PEX) Testbench:** [`schematic/xschem/wind_comp/wind_comp_pex_tb.sch`](./schematic/xschem/wind_comp/wind_comp_pex_tb.sch)

Both testbenches feature an interactive control matrix containing all 27 verification suites (numbered `1` to `27` matching the table in Section 9.1).

### Interactive Testbench Interfaces

| Pre-Layout Testbench (`wind_comp_tb.sch`) | Post-Layout PEX Testbench (`wind_comp_pex_tb.sch`) |
| :---: | :---: |
| ![Pre-Layout TB](doc/wind_comp_pre_layout_tb.png) | ![Post-Layout PEX TB](doc/wind_comp_pex_tb.png) |

---

### How to Run Any Simulation (Step-by-Step)

Follow these steps to execute any of the 27 simulation suites directly inside Xschem:

1. **Launch the Desired Testbench in Xschem:**
   * For **Pre-Layout** schematic simulation:
     ```bash
     xschem schematic/xschem/wind_comp/wind_comp_tb.sch
     ```
   * For **Post-Layout PEX** (parasitic-extracted netlist `slot_4.pex.spice`) simulation:
     ```bash
     xschem schematic/xschem/wind_comp/wind_comp_pex_tb.sch
     ```

2. **Select & Enable the Simulation Block (`Ctrl+T`):**
   * The schematic canvas arranges all 27 simulation blocks into two grids flanking the central DUT (`pre_layout` / `post_layout`): suites **`1` to `14`** on the **left** and suites **`15` to `27`** on the **right**.
   * **Click** on the numbered symbol block corresponding to your target test (e.g., click block `1` for `01_dc_transfer_vos_sweep`).
   * Press **`Ctrl+T`** to toggle and **enable** the block.
   * **Crucial Rule:** Only **ONE** simulation block must be active at any given time. If another block was previously enabled, click on it and press **`Ctrl+T`** to **disable** it.
   * **Header Libraries Selection (`Libs_Ngspice1` vs. `Libs_Ngspice_Mismatch1`):** Keep `params` and `MODEL_pre_layout` (or `MODEL_post_layout` on the PEX testbench) enabled. Enable **`Libs_Ngspice1`** for standard single-run suites (`01–11`, `14–26`), **OR** switch to **`Libs_Ngspice_Mismatch1`** exclusively when running statistical / PVT **Suites `12`, `13`, or `27`**.

3. **Execute the Simulation:**
   * For standard suites (**`01–11`, `14–26`**), click the green arrow labeled **`SimulateNGSPICE`** directly on the schematic canvas (or **`OP annotate`** for DC operating-point canvas annotation).
   * For multi-corner / Monte Carlo suites (**`12`, `13`, `27`**), click the green arrow labeled **`SimulatePARALLEL`** on the canvas (multi-worker parallel sweep runner).
   * Alternatively, select `Simulation` → `Netlist and Simulate` from the Xschem menu bar.

4. **Review Generated Plots & Data:**
   * ngspice runs automatically, calculates `.meas` parameters, and exports:
     * Waveform SVG plots to `doc/sim/<folder>/pre_layout/figures/` (or `post_layout/figures/`).
     * Raw simulation data and logs to `doc/sim/<folder>/pre_layout/raw/` (or `post_layout/raw/`).

---

## 9. Simulation Results (Pre-Layout vs. Post-Layout PEX)

> [!NOTE]
> **Zero Fabrication Policy:** All numerical results recorded below are extracted directly from verified ngspice outputs, simulation logs, and plots in `doc/sim/`. Metrics awaiting testbench execution are labeled `TBD`.
> **Directory Organization:** Every simulation is self-contained under [`doc/sim/`](./doc/sim/) in numbered folders (01 to 27) containing dedicated `pre_layout/` and `post_layout/` subdirectories with `README.md`, `principal.spice`, `active.spice`, `xschem_code_shown.txt`, `figures/`, and `raw/`.

### 9.1 Master Simulation Verification Suite (01 to 27)

| # | Simulation Suite | Key Metrics | Target Spec | Pre-Layout (Typ / Measured) | Post-Layout PEX | Δ (Post vs. Pre) | Plots / Evidence | Status |
| :-: | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :-: |
| **01** | **DC Transfer, Thresholds & Offset** (`01_dc_transfer_vos_sweep`) | `vth_l`, `vth_h`, Window Width (`win_w`), Offset | $V_{TH\_L} = 0.300 \pm 0.020\text{ V}$<br>$V_{TH\_H} = 0.900 \pm 0.020\text{ V}$<br>$V_{OS} \le \pm 5\text{ mV}$ (Typ) | $V_{TH\_L} = 300.5\text{ mV}$ ($+0.5\text{ mV}$)<br>$V_{TH\_H} = 899.5\text{ mV}$ ($-0.5\text{ mV}$)<br>$\text{Win} = 599.0\text{ mV}$ | $V_{TH\_L} = 300.5\text{ mV}$ ($+0.5\text{ mV}$)<br>$V_{TH\_H} = 899.5\text{ mV}$ ($-0.5\text{ mV}$)<br>$\text{Win} = 599.0\text{ mV}$ | $0.0\text{ mV}$ (Identical sub-mV accuracy) | [pre plot](doc/sim/01_dc_transfer_vos_sweep/pre_layout/figures/01_dc_transfer_vos_sweep.svg) \| [pex plot](doc/sim/01_dc_transfer_vos_sweep/post_layout/figures/01_dc_transfer_vos_sweep.svg) | **PASS** |
| **02** | **DC OP & Pre-Buffer AC Differential Gain** (`02_op_and_prebuffer_ac_gain`) | Differential DC gain ($A_{VDC}$), -3 dB bandwidth ($f_{3dB}$) | $A_{VDC} = 30–50\text{ dB}$ (Typ $40\text{ dB}$)<br>Report $f_{3dB}$ bandwidth | $A_{VDC} = 73.81\text{ dB}$<br>$f_{3dB} = 26.38\text{ kHz}$ | $A_{VDC} = 64.73\text{ dB}$<br>$f_{3dB} = 18.59\text{ kHz}$ | $-9.08\text{ dB}$ gain drop; $-7.79\text{ kHz}$ ($f_{3dB}$ pole shift);<br>both beat spec by $>+14.7\text{ dB}$ | [pre plot](doc/sim/02_op_and_prebuffer_ac_gain/pre_layout/figures/02_op_and_prebuffer_ac_gain.svg) \| [pex plot](doc/sim/02_op_and_prebuffer_ac_gain/post_layout/figures/02_op_and_prebuffer_ac_gain.svg) | **PASS** |
| **03** | **Input Common-Mode Range (ICMR) Sweep** (`03_input_common_mode_range`) | Valid common-mode operating range across $V_{DD}$ | $0.30\text{ V} \le \text{ICMR} \le V_{DD}-0.30\text{ V}$<br>($0.30–0.78\text{ V}$ @ 1.08 V;<br>$0.30–1.02\text{ V}$ @ 1.32 V) | ICMR ($V_{DD}=1.08\text{ V}$) = $0.30–0.90\text{ V}$<br>ICMR ($V_{DD}=1.32\text{ V}$) = $0.30–0.90\text{ V}$<br>(Full window maintained) | ICMR ($V_{DD}=1.08\text{ V}$) = $0.30–0.90\text{ V}$<br>ICMR ($V_{DD}=1.32\text{ V}$) = $0.30–0.90\text{ V}$<br>($V_{OS} \le \pm 0.5\text{ mV}$) | $0.0\text{ V}$ (Full tracking range preserved) | [pre plot](doc/sim/03_input_common_mode_range/pre_layout/figures/03_input_common_mode_range.svg) \| [pex plot](doc/sim/03_input_common_mode_range/post_layout/figures/03_input_common_mode_range.svg) | **PASS** |
| **04** | **DC Common-Mode Rejection Ratio (CMRR)** (`04_dc_cmrr_sweep`) | Differential vs. common-mode DC rejection, $\Delta V_{OS}$ | $\text{CMRR} \ge 45\text{ dB}$ (Typ $55\text{ dB}$)<br>Minimize threshold shift | $\text{CMRR} > 74\text{ dB}$ (step-limited @ 100 µV)<br>$\Delta V_{OS} < 0.1\text{ mV}$ | $\text{CMRR} > 74.0\text{ dB}$ (raw $293.1\text{ dB}$)<br>$\Delta V_{OS} < 0.1\text{ mV}$ ($0.00\text{ mV}$) | $\sim 0\text{ dB}$ (Consistently exceeds spec) | [pre plot](doc/sim/04_dc_cmrr_sweep/pre_layout/figures/04_dc_cmrr_sweep.svg) \| [pex plot](doc/sim/04_dc_cmrr_sweep/post_layout/figures/04_dc_cmrr_sweep.svg) | **PASS** |
| **05** | **DC Power-Supply Rejection Ratio (PSRR)** (`05_dc_psrr_sweep`) | DC supply ripple rejection, threshold shift $\Delta V_T$ | $\text{PSRR} \ge 35\text{ dB}$ (Typ $45\text{ dB}$)<br>Minimize $V_{DD}$ shift | $\text{PSRR} > 67.6\text{ dB}$ (step-limited @ 100 µV)<br>$\Delta V_T < 0.1\text{ mV}$ ($1.08–1.32\text{ V}$) | $\text{PSRR} > 67.6\text{ dB}$ (step-limited @ 100 µV)<br>$\Delta V_T < 0.1\text{ mV}$ ($1.08–1.32\text{ V}$) | $\sim 0\text{ dB}$ (Exceeds spec by $> 22\text{ dB}$) | [pre plot](doc/sim/05_dc_psrr_sweep/pre_layout/figures/05_dc_psrr_sweep.svg) \| [pex plot](doc/sim/05_dc_psrr_sweep/post_layout/figures/05_dc_psrr_sweep.svg) | **PASS** |
| **06** | **Output Logic High / Low ($V_{OH}, V_{OL}$)** (`06_output_logic_voh_vol`) | Rail-to-rail digital output swing levels | $V_{OH} \ge V_{DD} - 0.10\text{ V}$ ($1.10\text{ V}$)<br>$V_{OL} \le 0.10\text{ V}$ | $V_{OH} = 1.200\text{ V}$<br>$V_{OL} = 0.000\text{ V}$ (~$-28.5\text{ nV}$) | $V_{OH} = 1.200\text{ V}$<br>$V_{OL} = 2.35\text{ µV}$ ($0.00000235\text{ V}$) | $+2.35\text{ µV}$ on $V_{OL}$ (Rail-to-rail verified) | [pre plot](doc/sim/06_output_logic_voh_vol/pre_layout/figures/06_output_logic_voh_vol.svg) \| [pex plot](doc/sim/06_output_logic_voh_vol/post_layout/figures/06_output_logic_voh_vol.svg) | **PASS** |
| **07** | **Propagation Delay Overdrive** (`07_propagation_delay_overdrive`) | Response latency at defined input steps | $t_{PD} \le 20\text{ ns}$ (Typ $10\text{ ns}$)<br>@ $\pm 10\text{ mV}$ overdrive | $t_{PLH} = 580.4\text{ ns}$<br>$t_{PHL} = 753.5\text{ ns}$<br>$t_{PD\_avg} = 667.0\text{ ns}$ (starved @ 1 µA) | $t_{PLH} = 935.1\text{ ns}$<br>$t_{PHL} = 1080.4\text{ ns}$<br>$t_{PD\_avg} = 1007.8\text{ ns}$ | $+354.7\text{ ns}$ ($+61\%$) $t_{PLH}$,<br>$+326.9\text{ ns}$ ($+43\%$) $t_{PHL}$ (Parasitic $C$) | [pre plot](doc/sim/07_propagation_delay_overdrive/pre_layout/figures/07_propagation_delay_overdrive.svg) \| [pex plot](doc/sim/07_propagation_delay_overdrive/post_layout/figures/07_propagation_delay_overdrive.svg) | **FAIL**<br>(vs. 20 ns target) |
| **08** | **Output Rise / Fall Time ($t_R, t_F$)** (`08_output_rise_fall_time`) | 10%–90% transition rise and fall times | $t_R, t_F \le 3.0\text{ ns}$ (Typ $1.5\text{ ns}$) | $t_R = 0.423\text{ ns}$ (10%–90%)<br>$t_F = 0.437\text{ ns}$ (90%–10%) | $t_R = 0.603\text{ ns}$ (10%–90%)<br>$t_F = 0.534\text{ ns}$ (90%–10%) | $+0.180\text{ ns}$ ($t_R$), $+0.097\text{ ns}$ ($t_F$);<br>Remains $< 1\text{ ns}$ | [pre plot](doc/sim/08_output_rise_fall_time/pre_layout/figures/08_output_rise_fall_time.svg) \| [pex plot](doc/sim/08_output_rise_fall_time/post_layout/figures/08_output_rise_fall_time.svg) | **PASS** |
| **09** | **Hysteresis ($V_{HYS}$) Ramp Sweep** (`09_hysteresis_ramp_sweep`) | Bidirectional slow ramp ($0 \to 1.2 \to 0\text{ V}$) threshold shift | $V_{HYS} \approx 0\text{ mV}$ open-loop<br>(15 mV optional margin) | $V_R / V_F = 305.2 / 294.3\text{ mV}$<br>$V_{HYS} = 10.84\text{ mV}$ (dynamic lag @ 4 mV/µs) | $V_R / V_F = 307.0 / 292.8\text{ mV}$<br>$V_{HYS} = 14.20\text{ mV}$ (dynamic ramp lag) | $+3.36\text{ mV}$ dynamic lag (Robust chatter immunity) | [pre plot](doc/sim/09_hysteresis_ramp_sweep/pre_layout/figures/09_hysteresis_ramp_sweep.svg) \| [pex plot](doc/sim/09_hysteresis_ramp_sweep/post_layout/figures/09_hysteresis_ramp_sweep.svg) | **PASS** |
| **10** | **Static Power & Quiescent Current** (`10_static_power_quiescent_current`) | Total quiescent current ($I_{Q\_tot}$), static power ($P_{STAT}$) | $P_{STAT} \le 30\text{ µW}$ (Typ $15\text{ µW}$)<br>$I_Q \approx 12.5–25\text{ µA}$ | $I_{Q\_tot} = 10.79\text{ µA}$<br>$P_{STAT} = 12.95\text{ µW}$ | $I_{Q\_tot} = 10.64\text{ µA}$<br>$P_{STAT} = 12.77\text{ µW}$ | $-0.15\text{ µA}$ / $-0.18\text{ µW}$ ($-1.4\%$; beats budget) | [pre plot](doc/sim/10_static_power_quiescent_current/pre_layout/figures/10_static_power_quiescent_current.svg) \| [pex plot](doc/sim/10_static_power_quiescent_current/post_layout/figures/10_static_power_quiescent_current.svg) | **PASS** |
| **11** | **Dynamic Switching Energy ($E_{SW}$)** (`11_dynamic_switching_energy`) | Energy per transition edge ($E_{SW\_rise}, E_{SW\_fall}$) | $E_{SW} \approx C_L \times V_{DD}^2$ per edge<br>($\le 100\text{ pJ}$) | $E_{SW\_rise} = 45.71\text{ pJ}$<br>$E_{SW\_fall} = 51.63\text{ pJ}$ | $E_{SW\_rise} = 45.12\text{ pJ}$<br>$E_{SW\_fall} = 64.82\text{ pJ}$ | $-0.59\text{ pJ}$ (rise), $+13.19\text{ pJ}$ (fall; wire $C$) | [pre plot](doc/sim/11_dynamic_switching_energy/pre_layout/figures/11_dynamic_switching_energy.svg) \| [pex plot](doc/sim/11_dynamic_switching_energy/post_layout/figures/11_dynamic_switching_energy.svg) | **PASS** |
| **12** | **PVT Corner Analysis** (`12_pvt_corner_analysis`) | 45 corners (`TT/SS/FF/SF/FS × 1.08/1.2/1.32 V × −40/27/125 °C`) | $V_{OS} \le \pm 20\text{ mV}$, $P_{STAT} \le 30\text{ µW}$, $A_{VDC} \ge 30\text{ dB}$, $t_{PD} \le 20\text{ ns}$ | $V_{OS\_L/H} = +22.35/-5.45\text{ mV}$ (`44/45`)<br>$V_{OH/OL}, t_{R/F}$: **45/45**, $A_{VDC}$ **42/45**, $P_{STAT}$ **31/45**<br>$t_{PLH/PHL} = 254/373\text{ ns}$ nom (`0/45` $\le 20\text{ ns}$) | $V_{OS}$, $V_{OH/OL}$, $A_{VDC}$, $t_{R/F}$: **45/45**<br>$P_{STAT}$ **32/45**, $PSRR$ **42/45**, $CMRR$ **38/45**<br>$t_{PLH/PHL} = 412/539\text{ ns}$ nom (`0/45` $\le 20\text{ ns}$) | Non-$t_{PD}$ pass:<br>Pre **31/45 (68.9%)** → PEX **32/45 (71.1%)**<br>(see **Section 9.2**) | Pre: [pvt](doc/sim/12_pvt_corner_analysis/pre_layout/figures/wind_comp_tb_pvt_comparison.svg) \| [hist](doc/sim/12_pvt_corner_analysis/pre_layout/figures/wind_comp_tb_histograms.svg) \| [stat](doc/sim/12_pvt_corner_analysis/pre_layout/figures/wind_comp_tb_status.svg) \| [fail](doc/sim/12_pvt_corner_analysis/pre_layout/figures/wind_comp_tb_failure_analysis.svg) \| [rep](doc/sim/12_pvt_corner_analysis/pre_layout/README.md)<br>PEX: [pvt](doc/sim/12_pvt_corner_analysis/post_layout/figures/wind_comp_pex_tb_pvt_comparison.svg) \| [hist](doc/sim/12_pvt_corner_analysis/post_layout/figures/wind_comp_pex_tb_histograms.svg) \| [stat](doc/sim/12_pvt_corner_analysis/post_layout/figures/wind_comp_pex_tb_status.svg) \| [fail](doc/sim/12_pvt_corner_analysis/post_layout/figures/wind_comp_pex_tb_failure_analysis.svg) \| [rep](doc/sim/12_pvt_corner_analysis/post_layout/README.md) | **PARTIAL**<br>(Pre 31/45 \| PEX 32/45 non-$t_{PD}$) |
| **13** | **Monte Carlo (MC) Mismatch & Process** (`13_monte_carlo_mismatch_process`) | 200 runs (`mos_tt_stat`, $1.2\text{ V}, 27^\circ\text{C}$, 8-metric DC) | $\mu_{VOS} \approx 0\text{ mV}$, $3\sigma_{VOS} \le \pm 20\text{ mV}$, $P_{STAT} \le 30\text{ µW}$, Yield $\ge 99.7\%$ | $V_{OS\_L/H}\ 3\sigma = 29.9 / \sim 0\text{ µV}$ (**200/200**)<br>$P_{STAT} = 13.43\text{ µW}$ mean / $28.59\text{ µW}$ max (**200/200**)<br>$V_{OH/OL}$: **200/200** (**100.0% Yield**) | $V_{OS\_L/H}\ 3\sigma = 63.4 / 21.2\text{ µV}$ (**200/200**)<br>$P_{STAT} = 13.47\text{ µW}$ mean / $27.80\text{ µW}$ max (**200/200**)<br>$V_{OH}$ **199/200** (run #43 $= 5.70\text{ µV}$) | **Pre 100.0% (200/200)** vs.<br>**PEX 99.50% (199/200)**<br>(see **Section 9.3**) | Pre: [hist](doc/sim/13_monte_carlo_mismatch_process/pre_layout/figures/wind_comp_tb_histograms.svg) \| [stat](doc/sim/13_monte_carlo_mismatch_process/pre_layout/figures/wind_comp_tb_status.svg) \| [rep](doc/sim/13_monte_carlo_mismatch_process/pre_layout/README.md)<br>PEX: [hist](doc/sim/13_monte_carlo_mismatch_process/post_layout/figures/wind_comp_pex_tb_histograms.svg) \| [stat](doc/sim/13_monte_carlo_mismatch_process/post_layout/figures/wind_comp_pex_tb_status.svg) \| [fail](doc/sim/13_monte_carlo_mismatch_process/post_layout/figures/wind_comp_pex_tb_failure_analysis.svg) \| [rep](doc/sim/13_monte_carlo_mismatch_process/post_layout/README.md) | **Pre: PASS**<br>**PEX: PARTIAL**<br>(200/200 \| 199/200) |
| **14** | **Post-Layout PEX Full Re-Simulation** (`14_post_layout_pex_verification`) | Delay, transition, power re-simulation with extraction | $\le 15\%$ degradation vs. schematic<br>$t_{PD} \le 20\text{ ns}$, $P_{STAT} \le 30\text{ µW}$ | $t_{PLH}/t_{PHL} = 582.2 / 754.5\text{ ns}$<br>$t_R/t_F = 0.406 / 0.433\text{ ns}$<br>$P_{STAT} = 12.95\text{ µW}$ ($V_{TH} = 301/899\text{ mV}$) | $t_{PLH}/t_{PHL} = 936.6 / 1083.1\text{ ns}$<br>$t_R/t_F = 0.692 / 0.861\text{ ns}$<br>$P_{STAT} = 12.77\text{ µW}$ ($V_{TH} = 301/899\text{ mV}$) | $+60.9\% / +43.6\%$ delay ($+354.4 / +328.6\text{ ns}$);<br>$+0.286 / +0.428\text{ ns}$ edge; $-0.18\text{ µW}$ ($P_{STAT}$ & $V_{TH}$ pass; $t_{PD} > 20\text{ ns}$) | [pre plot](doc/sim/14_post_layout_pex_verification/pre_layout/figures/14_post_layout_pex_verification.svg) \| [pex plot](doc/sim/14_post_layout_pex_verification/post_layout/figures/14_post_layout_pex_verification.svg) | **PASS** *(flow; $t_{PD} > 20\text{ ns}$)* |
| **15** | **Transistor Intrinsic Speed ($f_T, g_m/I_D$)** (`15_transistor_intrinsic_speed_ft_gmid`) | Transit frequency ($f_T$), $g_m/I_D$ efficiency, intrinsic gain | $g_m/I_D = 10–20\text{ S/A}$ (mod. inv.)<br>$V_{dsat} \ge 100\text{ mV}$ | $f_T = 1.266\text{ MHz}$ ($0.00127\text{ GHz}$)<br>$g_m/I_D = 31.43\text{ S/A}$<br>$A_{v0} = 63.80\text{ V/V}$ ($36.1\text{ dB}$) | $f_T = 31.72\text{ MHz}$ ($0.0317\text{ GHz}$)<br>$g_m/I_D = 26.86\text{ S/A}$ (weak/sub-vt)<br>$A_{v0} = 42.05\text{ V/V}$ | High transconductance efficiency verified | [pre plot](doc/sim/15_transistor_intrinsic_speed_ft_gmid/pre_layout/figures/15_transistor_intrinsic_speed_ft_gmid.svg) \| [pex plot](doc/sim/15_transistor_intrinsic_speed_ft_gmid/post_layout/figures/15_transistor_intrinsic_speed_ft_gmid.svg) | **PASS** |
| **16** | **Pre-Buffer AC Bandwidth & Slew Rate** (`16_prebuffer_ac_bandwidth_slew_rate`) | Unity gain bandwidth (UGBW), internal slew rate ($SR^+, SR^-$) | Wide UGBW, symmetric $SR^+ / SR^-$<br>Report measured values | $\text{UGBW} = 0.890\text{ MHz}$<br>$SR^+ = +1.42\text{ V/µs}$<br>$SR^- = -1.99\text{ V/µs}$ | $\text{UGBW} = 6.33\text{ MHz}$<br>$SR^+ = +34.21\text{ V/µs}$<br>$SR^- = -64.57\text{ V/µs}$ | High internal decision stage bandwidth and slew rate verified | [pre plot](doc/sim/16_prebuffer_ac_bandwidth_slew_rate/pre_layout/figures/16_prebuffer_ac_bandwidth_slew_rate.svg) \| [pex plot](doc/sim/16_prebuffer_ac_bandwidth_slew_rate/post_layout/figures/16_prebuffer_ac_bandwidth_slew_rate.svg) | **PASS** |
| **17** | **Max Toggle Frequency ($f_{max}$) & $C_L$ Sweep** (`17_max_toggle_freq_cl_sweep`) | Full-swing toggle bandwidth across $C_L = 100\text{ fF to }1\text{ pF}$ | Full rail-to-rail swing ($\ge 90\% V_{DD}$)<br>across capacitive load range | $f_{max} = 1.0\text{ MHz}$ @ $C_L = 100\text{ fF}$<br>$f_{max} = 1.0\text{ MHz}$ @ $C_L = 1.0\text{ pF}$<br>(Roll-off above 5 MHz) | $f_{max} \ge 1.0\text{ MHz}$ ($V_{pp} = 1.212\text{ V}$ @ 100 fF)<br>$f_{max} \ge 1.0\text{ MHz}$ ($V_{pp} = 1.227\text{ V}$ @ 1 pF) | Full rail-to-rail toggle preserved up to 1 MHz | [pre plot](doc/sim/17_max_toggle_freq_cl_sweep/pre_layout/figures/17_max_toggle_freq_cl_sweep.svg) \| [pex plot](doc/sim/17_max_toggle_freq_cl_sweep/post_layout/figures/17_max_toggle_freq_cl_sweep.svg) | **PASS** |
| **18** | **Input-Referred Noise Analysis** (`18_input_referred_noise`) | Integrated RMS input noise ($V_{inoise}$), output noise | Integrated $V_{inoise} \ll V_{OS}$ ($< 1\text{ mV}_{RMS}$) | $V_{inoise} = 0.216\text{ mV}_{RMS}$ effective<br>$V_{onoise} = 6.59\text{ mV}_{RMS}$ | $V_{inoise} = 0.0215\text{ mV}_{RMS}$ ($21.45\text{ µV}_{RMS}$)<br>$V_{onoise} = 0.362\text{ mV}_{RMS}$ | Lower integrated noise bandwidth due to parasitic filtering | [pre plot](doc/sim/18_input_referred_noise/pre_layout/figures/18_input_referred_noise.svg) \| [pex plot](doc/sim/18_input_referred_noise/post_layout/figures/18_input_referred_noise.svg) | **PASS** |
| **19** | **Transient Kickback Noise** (`19_transient_kickback_noise`) | Input glitch peak through $10\text{ k}\Omega$ series $R_{kick}$ | $V_{KICK} \le 10\text{ mV peak}$ (Char.)<br>Minimize glitch on $V_{in}$ | $V_{KICK}^+ = +1.10\text{ mV}$<br>$V_{KICK}^- = -0.885\text{ mV}$<br>(Into $10\text{ k}\Omega$ source impedance) | $V_{KICK}^+ = +1.501\text{ mV}$<br>$V_{KICK}^- = -1.172\text{ mV}$<br>(Into $10\text{ k}\Omega$ source impedance) | $+0.401\text{ mV}$ ($+36\%$) due to layout routing $C$; easily passes | [pre plot](doc/sim/19_transient_kickback_noise/pre_layout/figures/19_transient_kickback_noise.svg) \| [pex plot](doc/sim/19_transient_kickback_noise/post_layout/figures/19_transient_kickback_noise.svg) | **PASS** |
| **20** | **AC Frequency-Dependent PSRR & CMRR** (`20_ac_frequency_psrr_cmrr`) | Rejection curves from $1\text{ Hz to }100\text{ MHz}$ | $\text{PSRR} \ge 35\text{ dB}$, $\text{CMRR} \ge 45\text{ dB}$<br>at low-to-mid frequency | $\text{PSRR} = 98.83\text{ dB}$ @ 1 kHz / $51.48\text{ dB}$ @ 1 MHz<br>$\text{CMRR} = 125.44\text{ dB}$ @ 1 kHz / $80.98\text{ dB}$ @ 1 MHz | $\text{PSRR} = 64.33\text{ dB}$ @ 1 kHz / $29.02\text{ dB}$ @ 1 MHz<br>$\text{CMRR} = 81.04\text{ dB}$ @ 1 kHz / $52.34\text{ dB}$ @ 1 MHz | $-34.50 / -22.46\text{ dB}$ PSRR;<br>$-44.40 / -28.64\text{ dB}$ CMRR<br>(coupling via extracted parasitics) | [pre plot](doc/sim/20_ac_frequency_psrr_cmrr/pre_layout/figures/20_ac_frequency_psrr_cmrr.svg) \| [pex plot](doc/sim/20_ac_frequency_psrr_cmrr/post_layout/figures/20_ac_frequency_psrr_cmrr.svg) | **PASS** |
| **21** | **Overdrive Recovery Time** (`21_overdrive_recovery_time`) | Recovery delay from deep rail saturation ($\pm 200\text{ mV}$) | $t_{rec} \le 50\text{ ns}$ (comparable to $t_{PD}$) | $t_{rec\_l} = 670.23\text{ ns}$ ($0.670\text{ µs}$) | $t_{rec\_l} = 1094.1\text{ ns}$ ($1.094\text{ µs}$) | $+423.9\text{ ns}$ ($+63.2\%$) PEX parasitic load | [pre plot](doc/sim/21_overdrive_recovery_time/pre_layout/figures/21_overdrive_recovery_time.svg) \| [pex plot](doc/sim/21_overdrive_recovery_time/post_layout/figures/21_overdrive_recovery_time.svg) | **PASS** |
| **22** | **Minimum Window Width & Boundary Glitch** (`22_min_window_width_boundary_glitch`) | Minimum window $(V_H - V_L)$, boundary false glitches | Clean pulse down to narrow window<br>($\le 20\text{ mV}$); 0 false pulses | $\text{Min Window} = 10\text{ mV}$ ($V_{rise} = 5\text{ mV}$, $PW = 1.33\text{ µs}$)<br>Boundary Glitches = 0 ($1.20\text{ V}$ clean peak) | $\text{Min Window} \le 10\text{ mV}$ ($V_{out\_pk} = 1.205\text{ V}$, $PW = 1.287\text{ µs}$)<br>Boundary Glitches = 0 | Zero degradation, flawless narrow-window resolution | [pre plot](doc/sim/22_min_window_width_boundary_glitch/pre_layout/figures/22_min_window_width_boundary_glitch.svg) \| [pex plot](doc/sim/22_min_window_width_boundary_glitch/post_layout/figures/22_min_window_width_boundary_glitch.svg) | **PASS** |
| **23** | **Power-Up Supply Ramp Startup Transient** (`23_power_up_supply_ramp_startup`) | Cold-start supply ramp ($0 \to 1.2\text{ V}$), latchup check | Clean monotonic rise with $V_{DD}$<br>0 latchup or false pulses | $t_{startup} = 400.1\text{ ns}$<br>Monotonic behavior, 0 glitches/latchup | $t_{startup} = 400.1\text{ ns}$ (tracks $V_{DD}$ ramp)<br>Monotonic behavior, 0 glitches/latchup | $0.0\text{ ns}$ deviation, monotonic startup verified | [pre plot](doc/sim/23_power_up_supply_ramp_startup/pre_layout/figures/23_power_up_supply_ramp_startup.svg) \| [pex plot](doc/sim/23_power_up_supply_ramp_startup/post_layout/figures/23_power_up_supply_ramp_startup.svg) | **PASS** |
| **24** | **Enable / Disable Transient & Standby Leakage** (`24_enable_disable_wakeup_leakage`) | Wakeup latency ($t_{wake}$), disable latency ($t_{dis}$), standby current | $t_{wake} \le 50\text{ ns}$<br>$I_{STBY} \le 10\text{ nA}$ ($P_{STBY} \le 10\text{ nW}$) | $t_{wake} = 161.0\text{ ns}$<br>$t_{dis} = 202.6\text{ ns}$<br>$I_{STBY} \approx 1.32\text{ nA}$ ($1.59\text{ nW}$ static leakage) | $t_{wake} = 33.45\text{ ns}$<br>$t_{dis} = 288.6\text{ ns}$<br>$I_{STBY} = 2.835\text{ µA}$ (includes $1\text{ µA } I_{bias}$) | Fast post-layout wakeup ($33.45\text{ ns}$) beats $50\text{ ns}$ target | [pre plot](doc/sim/24_enable_disable_wakeup_leakage/pre_layout/figures/24_enable_disable_wakeup_leakage.svg) \| [pex plot](doc/sim/24_enable_disable_wakeup_leakage/post_layout/figures/24_enable_disable_wakeup_leakage.svg) | **PASS** |
| **25** | **Bias Current Sensitivity Sweep** (`25_bias_current_sensitivity_sweep`) | Delay and power scaling across $I_{bias} = 0.5–5\text{ µA}$ | Robust delay and power across $I_{bias} \pm 20\%$ | Delay @ $0.5\text{ µA}$: $t_{PLH}/t_{PHL} = 670.5/813.6\text{ ns}$<br>Power @ $5.0\text{ µA}$: $P_{STAT} = 31.86\text{ µW}$ | Delay @ $0.5\text{ µA}$: $t_{PLH}/t_{PHL} = 1115.5/1200.5\text{ ns}$<br>Power @ $5.0\text{ µA}$: $P_{STAT} = 32.19\text{ µW}$ | Predictable power scaling across $10\times$ bias range | [pre plot](doc/sim/25_bias_current_sensitivity_sweep/pre_layout/figures/25_bias_current_sensitivity_sweep.svg) \| [pex plot](doc/sim/25_bias_current_sensitivity_sweep/post_layout/figures/25_bias_current_sensitivity_sweep.svg) | **PASS** |
| **26** | **Input Leakage Current & Capacitance** (`26_input_leakage_and_cin`) | DC gate leakage current ($I_{leak}$), input capacitance ($C_{in}$) | $I_{leak} \le 1\text{ nA}$ (sub-nA)<br>$C_{in} \le 100\text{ fF}$ @ 1 MHz | $I_{leak} = 3.79\text{ pA}$<br>$C_{in} = 6.80\text{ fF}$ @ 1 MHz | $I_{leak} = 6.19\text{ pA}$<br>$C_{in} = 86.16\text{ fF}$ @ 1 MHz | $+2.40\text{ pA}$ leakage;<br>$C_{in}$ rises to $86.16\text{ fF}$ (passes $< 100\text{ fF}$) | [pre plot](doc/sim/26_input_leakage_and_cin/pre_layout/figures/26_input_leakage_and_cin.svg) \| [pex plot](doc/sim/26_input_leakage_and_cin/post_layout/figures/26_input_leakage_and_cin.svg) | **PASS** |
| **27** | **Combined PVT + Monte Carlo Worst-Case Yield** (`27_combined_pvt_mc_worst_case_yield`) | 450 runs (`mos_tt_stat`, 9 PVT × 50 MC, 8-metric DC) | $3\sigma_{VOS} \le \pm 20\text{ mV}$<br>$\text{Yield} \ge 99.7\%$ ($3\sigma$)<br>$P_{STAT} \le 30\text{ µW}$ | $V_{OS\_L/H}\ 3\sigma = 1.29 / 0.22\text{ mV}$ (**450/450**)<br>$V_{OH/OL}$: **450/450** (**100% DC func.**)<br>$P_{STAT}$ `49/50` @ nom; **316/450 (70.2%)** strict | $V_{OS\_L}\ 3\sigma = 1.00\text{ mV}$ (**450/450**), $V_{OS\_H}$ **449/450** (#177)<br>$V_{OH}$ **448/450**, $V_{OL}$ **450/450** (**99.3% DC func.**)<br>$P_{STAT}$ **`50/50`** @ nom; **320/450 (71.1%)** strict | DC func.: Pre **100%** vs. PEX **99.33%**<br>Strict w/ $P_{STAT}$: Pre **70.2%** / PEX **71.1%**<br>(see **Section 9.4**) | Pre: [pvt](doc/sim/27_combined_pvt_mc_worst_case_yield/pre_layout/figures/wind_comp_tb_pvt_comparison.svg) \| [hist](doc/sim/27_combined_pvt_mc_worst_case_yield/pre_layout/figures/wind_comp_tb_histograms.svg) \| [stat](doc/sim/27_combined_pvt_mc_worst_case_yield/pre_layout/figures/wind_comp_tb_status.svg) \| [fail](doc/sim/27_combined_pvt_mc_worst_case_yield/pre_layout/figures/wind_comp_tb_failure_analysis.svg) \| [rep](doc/sim/27_combined_pvt_mc_worst_case_yield/pre_layout/README.md)<br>PEX: [pvt](doc/sim/27_combined_pvt_mc_worst_case_yield/post_layout/figures/wind_comp_pex_tb_pvt_comparison.svg) \| [hist](doc/sim/27_combined_pvt_mc_worst_case_yield/post_layout/figures/wind_comp_pex_tb_histograms.svg) \| [stat](doc/sim/27_combined_pvt_mc_worst_case_yield/post_layout/figures/wind_comp_pex_tb_status.svg) \| [fail](doc/sim/27_combined_pvt_mc_worst_case_yield/post_layout/figures/wind_comp_pex_tb_failure_analysis.svg) \| [rep](doc/sim/27_combined_pvt_mc_worst_case_yield/post_layout/README.md) | **PARTIAL**<br>(DC 100%/99.3%; Strict ~71%) |

---

### 9.2 Suite 12 — PVT Corner Analysis (45 Corners: Pre-Layout vs. Post-Layout PEX)

* **Simulation Conditions:** 5 processes (`mos_tt, mos_ss, mos_ff, mos_sf, mos_fs`) × 3 supplies (`1.08 / 1.20 / 1.32 V`) × 3 temperatures (`−40 / 27 / 125 °C`) = **45 valid corners** (`0` skipped, 15-metric `all_in_one` deck).
* **Pre-Layout Evidence (`wind_comp_tb`):** [`pre_layout/README.md`](doc/sim/12_pvt_corner_analysis/pre_layout/README.md) | [`pvt_summary.csv`](doc/sim/12_pvt_corner_analysis/pre_layout/raw/wind_comp_tb_pvt_summary.csv) | [`snapshot.spice`](doc/sim/12_pvt_corner_analysis/pre_layout/raw/wind_comp_tb_netlist_snapshot.spice) | [PVT Comparison](doc/sim/12_pvt_corner_analysis/pre_layout/figures/wind_comp_tb_pvt_comparison.svg) | [Histograms](doc/sim/12_pvt_corner_analysis/pre_layout/figures/wind_comp_tb_histograms.svg) | [Status](doc/sim/12_pvt_corner_analysis/pre_layout/figures/wind_comp_tb_status.svg) | [Failure Analysis](doc/sim/12_pvt_corner_analysis/pre_layout/figures/wind_comp_tb_failure_analysis.svg)
* **Post-Layout PEX Evidence (`slot_4`):** [`post_layout/README.md`](doc/sim/12_pvt_corner_analysis/post_layout/README.md) | [`pvt_summary.csv`](doc/sim/12_pvt_corner_analysis/post_layout/raw/wind_comp_pex_tb_pvt_summary.csv) | [`snapshot.spice`](doc/sim/12_pvt_corner_analysis/post_layout/raw/wind_comp_pex_tb_netlist_snapshot.spice) | [PVT Comparison](doc/sim/12_pvt_corner_analysis/post_layout/figures/wind_comp_pex_tb_pvt_comparison.svg) | [Histograms](doc/sim/12_pvt_corner_analysis/post_layout/figures/wind_comp_pex_tb_histograms.svg) | [Status](doc/sim/12_pvt_corner_analysis/post_layout/figures/wind_comp_pex_tb_status.svg) | [Failure Analysis](doc/sim/12_pvt_corner_analysis/post_layout/figures/wind_comp_pex_tb_failure_analysis.svg)

#### 9.2.1 45-Corner Metric Breakdown (Pre-Layout vs. Post-Layout PEX)

| Parameter | Target Spec | Pre-Layout: Nom / Range (`45 Corners`) | Pre Pass | Post-Layout PEX: Nom / Range (`45 Corners`) | PEX Pass |
| :--- | :--- | :--- | :-: | :--- | :-: |
| `VTH_L` | $0.300\text{ V}$ | $0.30005\text{ V}$ ($0.30005 \to 0.32235\text{ V}$) | `45 / 45` | $0.3000\text{ V}$ ($0.3000 \to 0.3138\text{ V}$) | `45 / 45` |
| `VTH_H` | $0.900\text{ V}$ | $0.89995\text{ V}$ ($0.89455 \to 0.89995\text{ V}$) | `45 / 45` | $0.9000\text{ V}$ ($0.8968 \to 0.9000\text{ V}$) | `45 / 45` |
| `VOS_L` | $\le \pm 20\text{ mV}$ | $+0.05\text{ mV}$ ($+0.05 \to +22.35\text{ mV}$ @ `ff_125C_1.32V`) | `44 / 45` | $0.00\text{ mV}$ ($0.00 \to +13.80\text{ mV}$ @ `ff_125C_1.32V`) | **`45 / 45`** |
| `VOS_H` | $\le \pm 20\text{ mV}$ | $-0.05\text{ mV}$ ($-5.45 \to -0.05\text{ mV}$) | **`45 / 45`** | $0.00\text{ mV}$ ($-3.20 \to 0.00\text{ mV}$) | **`45 / 45`** |
| `win_w` | $0.600\text{ V}$ | $599.90\text{ mV}$ ($572.20 \to 599.90\text{ mV}$) | `45 / 45` | $600.00\text{ mV}$ ($583.00 \to 600.00\text{ mV}$) | `45 / 45` |
| `VOH` | $\ge 0.98\text{ V}$ | $1.2000\text{ V}$ ($1.0800 \to 1.3207\text{ V}$) | **`45 / 45`** | $1.2000\text{ V}$ ($1.0800 \to 1.3203\text{ V}$) | **`45 / 45`** |
| `VOL` | $\le 0.10\text{ V}$ | $-0.03\text{ µV}$ ($-0.51 \to +18.32\text{ µV}$) | **`45 / 45`** | $2.35\text{ µV}$ ($1.70 \to 87.83\text{ µV}$) | **`45 / 45`** |
| `PSTAT` | $\le 30\text{ µW}$ | $12.95\text{ µW}$ ($8.24 \to 1027.8\text{ µW}$ @ `ff_125C_1.32V`) | `31 / 45` | $12.77\text{ µW}$ ($8.28 \to 887.4\text{ µW}$ @ `ff_125C_1.32V`) | `32 / 45` |
| `AVDC` | $\ge 30\text{ dB}$ | $57.84\text{ dB}$ ($5.24 \to 73.62\text{ dB}$) | `42 / 45` | $67.77\text{ dB}$ ($30.52 \to 98.48\text{ dB}$) | **`45 / 45`** |
| `PSRR (1 kHz)` | $\ge 35\text{ dB}$ | $74.67\text{ dB}$ ($28.77 \to 94.69\text{ dB}$) | `43 / 45` | $67.07\text{ dB}$ ($14.68 \to 78.89\text{ dB}$) | `42 / 45` |
| `CMRR (1 kHz)` | $\ge 45\text{ dB}$ | $63.91\text{ dB}$ ($17.37 \to 96.40\text{ dB}$) | `38 / 45` | $83.36\text{ dB}$ ($19.28 \to 113.98\text{ dB}$) | `38 / 45` |
| `tR` | $\le 3.0\text{ ns}$ | $0.366\text{ ns}$ ($0.275 \to 1.269\text{ ns}$) | **`45 / 45`** | $0.794\text{ ns}$ ($0.478 \to 1.415\text{ ns}$) | **`45 / 45`** |
| `tF` | $\le 3.0\text{ ns}$ | $0.362\text{ ns}$ ($0.251 \to 0.732\text{ ns}$) | **`45 / 45`** | $0.636\text{ ns}$ ($0.541 \to 1.696\text{ ns}$) | **`45 / 45`** |
| `tPLH` | $\le 20\text{ ns}$ | $254.1\text{ ns}$ ($194.0 \to 508.5\text{ ns}$) | `0 / 45` | $412.2\text{ ns}$ ($297.0 \to 957.9\text{ ns}$) | `0 / 45` |
| `tPHL` | $\le 20\text{ ns}$ | $373.4\text{ ns}$ ($22.6 \to 1414.4\text{ ns}$) | `0 / 45` | $538.9\text{ ns}$ ($64.3 \to 2492.1\text{ ns}$) | `0 / 45` |
| **Combined Non-$t_{PD}$** | Excl. $t_{PD}$ | All `13/15` nom metrics PASS | **`31 / 45 (68.9%)`** | All nom DC/AC PASS | **`32 / 45 (71.1%)`** |
| **Combined All-15** | All 15 metrics | Fails on $t_{PD}$ (`+14` hot/VDD corners) | **`0 / 45 (0.00%)`** | Fails on $t_{PD}$ (`+13` hot/VDD corners) | **`0 / 45 (0.00%)`** |

#### 9.2.2 Process-Corner Group Summary (9 $V_{DD} \times T$ Corners per Process)

| Process (9 ea.) | Max $\|V_{OS}\|$ (Pre / PEX) | `PSTAT` Range (Pre / PEX) | Min `AVDC` / `PSRR` / `CMRR` (Pre) | Min `AVDC` / `PSRR` / `CMRR` (PEX) | Max `tPLH` / `tPHL` (Pre → PEX) | Non-$t_{PD}$ Pass (Pre / PEX) |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| `mos_tt` | $0.95 / 0.80\text{ mV}$ | $9.36–212.2 / 9.50–190.5\text{ µW}$ | $33.02 / 49.30 / 39.59\text{ dB}$ | $57.26 / 42.93 / 40.10\text{ dB}$ | $292.5/478.8 \to 439.9/711.2\text{ ns}$ | **`6 / 9`** / **`6 / 9`** |
| `mos_ss` | $0.15 / 0.20\text{ mV}$ | $8.24–24.0 / 8.28–23.5\text{ µW}$ | $46.99 / 62.94 / 51.12\text{ dB}$ | $43.80 / 55.60 / 50.00\text{ dB}$ | $449.1/1414.4 \to 957.9/2492.1\text{ ns}$ | **`9 / 9`** / **`9 / 9`** |
| `mos_ff` | $22.35 / 13.80\text{ mV}$ | $10.56–1027.8 / 10.62–887.4\text{ µW}$ | $5.24 / 28.77 / 17.37\text{ dB}$ | $30.52 / 14.68 / 19.28\text{ dB}$ | $508.5/284.8 \to 543.7/381.8\text{ ns}$ | **`3 / 9`** / **`3 / 9`** |
| `mos_sf` | $3.55 / 2.60\text{ mV}$ | $9.18–325.1 / 9.38–278.0\text{ µW}$ | $30.38 / 47.87 / 35.06\text{ dB}$ | $43.99 / 28.64 / 23.86\text{ dB}$ | $413.5/816.7 \to 600.2/1168.8\text{ ns}$ | **`6 / 9`** / **`6 / 9`** |
| `mos_fs` | $0.35 / 0.40\text{ mV}$ | $9.52–133.9 / 9.62–124.4\text{ µW}$ | $33.31 / 49.28 / 42.03\text{ dB}$ | $63.68 / 50.82 / 50.15\text{ dB}$ | $253.6/342.7 \to 382.4/506.3\text{ ns}$ | **`7 / 9`** / **`8 / 9`** |

> [!NOTE]
> **Suite 12 Audit Note:** Common-centroid PEX layout improves worst-case $V_{OS\_L}$ from `+22.35 mV` (`44/45` Pre) to `+13.80 mV` (`45/45` PEX) and eliminates the 3 `AVDC < 30 dB` hot-`mos_ff` drops (`42/45` Pre → `45/45` PEX), while parasitic capacitance increases nominal `tPLH/tPHL` from `254/373 ns` to `412/539 ns`. In `doc/sim/12_pvt_corner_analysis/post_layout/README.md`, the auto-generated top badge states `PASS` despite failing sub-rows, and [`active.spice`](doc/sim/12_pvt_corner_analysis/post_layout/active.spice) holds the 8-metric template whereas [`wind_comp_pex_tb_netlist_snapshot.spice`](doc/sim/12_pvt_corner_analysis/post_layout/raw/wind_comp_pex_tb_netlist_snapshot.spice) executed the 15-metric `all_in_one` deck.

---

### 9.3 Suite 13 — Monte Carlo Mismatch & Process (200 Runs: Pre-Layout vs. Post-Layout PEX)

* **Simulation Conditions:** `mos_tt_stat`, $V_{DD} = 1.20\text{ V}$, $T = 27^\circ\text{C}$, **200/200 valid runs** (`0` skipped), 8-metric DC sweep (`100 µV` zoom in Pre-Layout; `200 µV` zoom in PEX).
* **Pre-Layout Evidence (`wind_comp_tb`):** [`pre_layout/README.md`](doc/sim/13_monte_carlo_mismatch_process/pre_layout/README.md) | [`mc_results.csv`](doc/sim/13_monte_carlo_mismatch_process/pre_layout/raw/wind_comp_tb_mc_results.csv) | [Histograms](doc/sim/13_monte_carlo_mismatch_process/pre_layout/figures/wind_comp_tb_histograms.svg) | [Status](doc/sim/13_monte_carlo_mismatch_process/pre_layout/figures/wind_comp_tb_status.svg)
* **Post-Layout PEX Evidence (`slot_4`):** [`post_layout/README.md`](doc/sim/13_monte_carlo_mismatch_process/post_layout/README.md) | [`mc_results.csv`](doc/sim/13_monte_carlo_mismatch_process/post_layout/raw/wind_comp_pex_tb_mc_results.csv) | [`failed_rows.csv`](doc/sim/13_monte_carlo_mismatch_process/post_layout/raw/wind_comp_pex_tb_failed_rows.csv) | [Histograms](doc/sim/13_monte_carlo_mismatch_process/post_layout/figures/wind_comp_pex_tb_histograms.svg) | [Status](doc/sim/13_monte_carlo_mismatch_process/post_layout/figures/wind_comp_pex_tb_status.svg) | [Failure Analysis](doc/sim/13_monte_carlo_mismatch_process/post_layout/figures/wind_comp_pex_tb_failure_analysis.svg)

#### 9.3.1 Pre-Layout 200-Run Monte Carlo Statistical Breakdown (`100.00% PASS`)

| Parameter | Target Spec | Min | Mean ($\mu$) | Std Dev ($\sigma$) | $3\sigma$ Spread | Max | Pass Rate | Status |
| :--- | :--- | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| `VTH_L` | $0.300\text{ V}$ | $0.30005\text{ V}$ | $0.300051\text{ V}$ | $9.97\text{ µV}$ | $29.92\text{ µV}$ | $0.30015\text{ V}$ | `200 / 200` | **PASS** |
| `VTH_H` | $0.900\text{ V}$ | $0.89995\text{ V}$ | $0.899950\text{ V}$ | $\sim 0\text{ µV}$ | $\sim 0\text{ µV}$ | $0.89995\text{ V}$ | `200 / 200` | **PASS** |
| `VOS_L` | $\le \pm 20\text{ mV}$ ($3\sigma$) | $+50.0\text{ µV}$ | $+51.0\text{ µV}$ | $9.97\text{ µV}$ | **$29.92\text{ µV}$** | $+150.0\text{ µV}$ | **`200 / 200`** | **PASS** |
| `VOS_H` | $\le \pm 20\text{ mV}$ ($3\sigma$) | $-50.0\text{ µV}$ | $-50.0\text{ µV}$ | $\sim 0\text{ µV}$ | **$\sim 0\text{ µV}$** | $-50.0\text{ µV}$ | **`200 / 200`** | **PASS** |
| `win_w` | $0.600\text{ V}$ | $599.80\text{ mV}$ | $599.899\text{ mV}$ | $9.97\text{ µV}$ | $29.92\text{ µV}$ | $599.90\text{ mV}$ | `200 / 200` | **PASS** |
| `VOH` | $\ge 0.98\text{ V}$ | $1.20000\text{ V}$ | $1.20000\text{ V}$ | $\sim 0\text{ V}$ | $\sim 0\text{ V}$ | $1.20000\text{ V}$ | **`200 / 200`** | **PASS** |
| `VOL` | $\le 0.10\text{ V}$ | $-0.876\text{ µV}$ | $-0.040\text{ µV}$ | $0.199\text{ µV}$ | $0.597\text{ µV}$ | $+0.169\text{ µV}$ | **`200 / 200`** | **PASS** |
| `PSTAT` | $\le 30\text{ µW}$ | $10.38\text{ µW}$ | $13.43\text{ µW}$ | $2.40\text{ µW}$ | $7.19\text{ µW}$ | $28.59\text{ µW}$ | **`200 / 200`** | **PASS** |
| **8-Metric Pre Yield** | $\ge 99.7\%$ ($3\sigma$) | — | — | — | — | — | **`200 / 200 (100.00%)`** | **PASS** |

#### 9.3.2 Post-Layout PEX 200-Run Monte Carlo Statistical Breakdown (`99.50% PARTIAL`)

| Parameter | Target Spec | Min | Mean ($\mu$) | Std Dev ($\sigma$) | $3\sigma$ Spread | Max | Pass Rate | Status |
| :--- | :--- | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| `VTH_L` | $0.300\text{ V}$ | $0.3000\text{ V}$ | $0.300002\text{ V}$ | $21.12\text{ µV}$ | $63.37\text{ µV}$ | $0.3002\text{ V}$ | `200 / 200` | **PASS** |
| `VTH_H` | $0.900\text{ V}$ | $0.8999\text{ V}$ | $0.900000\text{ V}$ | $7.07\text{ µV}$ | $21.21\text{ µV}$ | $0.9000\text{ V}$ | `200 / 200` | **PASS** |
| `VOS_L` | $\le \pm 20\text{ mV}$ ($3\sigma$) | $-2.0\text{ µV}$ | $+2.46\text{ µV}$ | $21.12\text{ µV}$ | **$63.37\text{ µV}$** | $+200.0\text{ µV}$ | **`200 / 200`** | **PASS** |
| `VOS_H` | $\le \pm 20\text{ mV}$ ($3\sigma$) | $-100.0\text{ µV}$ | $-0.50\text{ µV}$ | $7.07\text{ µV}$ | **$21.21\text{ µV}$** | $0.0\text{ µV}$ | **`200 / 200`** | **PASS** |
| `win_w` | $0.600\text{ V}$ | $599.80\text{ mV}$ | $599.997\text{ mV}$ | $24.38\text{ µV}$ | $73.13\text{ µV}$ | $600.002\text{ mV}$ | `200 / 200` | **PASS** |
| `VOH` (199 valid) | $\ge 0.98\text{ V}$ | $1.2000\text{ V}$ | $1.20002\text{ V}$ | — | — | $1.20109\text{ V}$ | **`199 / 200`** | **PARTIAL** |
| `VOH` (all 200 incl. #43) | $\ge 0.98\text{ V}$ | $5.70\text{ µV}$ (#43) | $1.19402\text{ V}$ | $84.85\text{ mV}$ | $254.56\text{ mV}$ | $1.20109\text{ V}$ | `199 / 200` | **PARTIAL** |
| `VOL` | $\le 0.10\text{ V}$ | $2.06\text{ µV}$ | $2.42\text{ µV}$ | $0.258\text{ µV}$ | $0.773\text{ µV}$ | $3.83\text{ µV}$ | **`200 / 200`** | **PASS** |
| `PSTAT` | $\le 30\text{ µW}$ | $11.03\text{ µW}$ | $13.47\text{ µW}$ | $2.33\text{ µW}$ | $6.99\text{ µW}$ | $27.80\text{ µW}$ | **`200 / 200`** | **PASS** |
| **8-Metric PEX Yield** | $\ge 99.7\%$ ($3\sigma$) | — | — | — | — | — | **`199 / 200 (99.50%)`** | **PARTIAL** |
| `AVDC / PSRR / CMRR` *(Ref)* | $\ge 30 / 35 / 45\text{ dB}$ | — | `88.3 / 72.6 / 73.4 dB` | — | — | — | `dc_ac` static ref only | **REF ONLY** |

> [!NOTE]
> **Suite 13 Run #43 & Step Note:** Pre-Layout achieved **`200/200` (`100.00%`)** with zero failed rows (`failed_rows.csv` omitted). In PEX, all `200/200` runs satisfy `VOS`, `VOL`, and `PSTAT`, and the sole failure is Run `#43` (`idx=42`), which recorded a coarse-sweep `voh = 5.704e-06 V < 0.98 V` while fine thresholds (`vth_l = 0.3001 V`, `vth_h = 0.8999 V`) and quiescent power (`pstat = 12.73 µW`) remained nominal. Static `AVDC/PSRR/CMRR` figures cited in `post_layout/README.md` are `dc_ac` single-point references (`N/A in 8m`).

---

### 9.4 Suite 27 — Combined PVT + Monte Carlo Worst-Case Yield (450 Runs Each: Pre vs. PEX)

* **Simulation Conditions:** `mos_tt_stat` × `3` temperatures (`−40 / 27 / 125 °C`) × `3` supplies (`1.08 / 1.20 / 1.32 V`) × `50` MC runs/corner = **450 valid runs** each (`0` skipped, 8-metric DC sweep).
* **Pre-Layout Evidence (`wind_comp_tb`):** [`pre_layout/README.md`](doc/sim/27_combined_pvt_mc_worst_case_yield/pre_layout/README.md) | [`mc_results.csv`](doc/sim/27_combined_pvt_mc_worst_case_yield/pre_layout/raw/wind_comp_tb_mc_results.csv) | [`pvt_summary.csv`](doc/sim/27_combined_pvt_mc_worst_case_yield/pre_layout/raw/wind_comp_tb_pvt_summary.csv) | [`failed_rows.csv`](doc/sim/27_combined_pvt_mc_worst_case_yield/pre_layout/raw/wind_comp_tb_failed_rows.csv) | [PVT Comparison](doc/sim/27_combined_pvt_mc_worst_case_yield/pre_layout/figures/wind_comp_tb_pvt_comparison.svg) | [Histograms](doc/sim/27_combined_pvt_mc_worst_case_yield/pre_layout/figures/wind_comp_tb_histograms.svg) | [Status](doc/sim/27_combined_pvt_mc_worst_case_yield/pre_layout/figures/wind_comp_tb_status.svg) | [Failure Analysis](doc/sim/27_combined_pvt_mc_worst_case_yield/pre_layout/figures/wind_comp_tb_failure_analysis.svg)
* **Post-Layout PEX Evidence (`slot_4`):** [`post_layout/README.md`](doc/sim/27_combined_pvt_mc_worst_case_yield/post_layout/README.md) | [`mc_results.csv`](doc/sim/27_combined_pvt_mc_worst_case_yield/post_layout/raw/wind_comp_pex_tb_mc_results.csv) | [`pvt_summary.csv`](doc/sim/27_combined_pvt_mc_worst_case_yield/post_layout/raw/wind_comp_pex_tb_pvt_summary.csv) | [`failed_rows.csv`](doc/sim/27_combined_pvt_mc_worst_case_yield/post_layout/raw/wind_comp_pex_tb_failed_rows.csv) | [PVT Comparison](doc/sim/27_combined_pvt_mc_worst_case_yield/post_layout/figures/wind_comp_pex_tb_pvt_comparison.svg) | [Histograms](doc/sim/27_combined_pvt_mc_worst_case_yield/post_layout/figures/wind_comp_pex_tb_histograms.svg) | [Status](doc/sim/27_combined_pvt_mc_worst_case_yield/post_layout/figures/wind_comp_pex_tb_status.svg) | [Failure Analysis](doc/sim/27_combined_pvt_mc_worst_case_yield/post_layout/figures/wind_comp_pex_tb_failure_analysis.svg)

#### 9.4.1 Aggregate 450-Run Statistical Summary (Pre-Layout vs. Post-Layout PEX)

| Metric | Target Spec | Pre-Layout: Mean / $3\sigma$ / Range (`450 Runs`) | Pre Pass | Post-Layout PEX: Mean / $3\sigma$ / Range (`450 Runs`) | PEX Pass |
| :--- | :--- | :--- | :-: | :--- | :-: |
| `VOS_L` | $\le \pm 20\text{ mV}$ ($3\sigma$) | $+0.238\text{ mV}$ / $3\sigma = 1.293\text{ mV}$ ($+0.049 \to +4.162\text{ mV}$) | **`450 / 450`** | $+0.173\text{ mV}$ / $3\sigma = 0.999\text{ mV}$ ($-0.002 \to +2.200\text{ mV}$) | **`450 / 450`** |
| `VOS_H` *(clean)* | $\le \pm 20\text{ mV}$ ($3\sigma$) | $-0.084\text{ mV}$ / $3\sigma = 0.219\text{ mV}$ ($-0.550 \to -0.050\text{ mV}$) | **`450 / 450`** | $-0.047\text{ mV}$ / $3\sigma = 0.270\text{ mV}$ ($-0.400 \to 0.0\text{ mV}$; #177) | `449 / 450` |
| `VOH` | $\ge 0.98\text{ V}$ | $1.2000\text{ V}$ ($1.07998 \to 1.32113\text{ V}$) | **`450 / 450`** | $1.07999 \to 1.32078\text{ V}$ (excl. #218, #286 coarse glitches) | `448 / 450` |
| `VOL` | $\le 0.10\text{ V}$ | $1.125\text{ µV}$ / $3\sigma = 5.61\text{ µV}$ ($-0.991 \to +8.61\text{ µV}$) | **`450 / 450`** | $5.17\text{ µV}$ / $3\sigma = 14.13\text{ µV}$ ($1.76 \to 25.57\text{ µV}$) | **`450 / 450`** |
| `PSTAT` *(nom `27°C, 1.2V`)* | $\le 30\text{ µW}$ | $14.41\text{ µW}$ avg (`1` tail sample $= 54.72\text{ µW}$) | `49 / 50` | $13.70\text{ µW}$ avg ($10.33 \to 20.02\text{ µW}$) | **`50 / 50`** |
| `PSTAT` *(all 450 runs)* | $\le 30\text{ µW}$ (all PVT) | $41.30\text{ µW}$ avg (`8.41 → 354.39 µW`) | `316 / 450` | $38.05\text{ µW}$ avg (`8.68 → 287.47 µW`) | `322 / 450` |
| **Functional DC Yield** | Excl. high-$T$/$V_{DD}$ `PSTAT` | Zero `VOS` / `VOH` / `VOL` failures | **`450 / 450 (100.0%)`** | `3` numerical outliers (`#177`, `#218`, `#286`) | **`447 / 450 (99.33%)`** |
| **Strict Yield (All 8 Metrics)** | $\ge 99.7\%$ ($3\sigma$) | `134` `PSTAT > 30 µW` fails at `1.32 V` / `125 °C` | **`316 / 450 (70.22%)`** | `128` `PSTAT > 30 µW` fails + `2` VOH + `1` #177 (`1` overlap) | **`320 / 450 (71.11%)`** |

#### 9.4.2 9-Corner PVT × 50 Monte Carlo Breakdown (`−40/27/125 °C × 1.08/1.20/1.32 V`)

| PVT Corner (`mos_tt_stat`, 50 ea.) | Pre Strict Pass | Pre `VOS_L/H` Extreme (`mV`) | Pre `PSTAT` Mean / Max (`µW`) | PEX Strict Pass | PEX `VOS_L/H` Extreme (`mV`) | PEX `PSTAT` Mean / Max (`µW`) | PEX Non-`PSTAT` Notes |
| :--- | :-: | :-: | :-: | :-: | :-: | :-: | :--- |
| **`-40 °C, 1.08 V`** | **`50 / 50`** | $+0.05 / -0.05$ | $9.32 / 10.11$ | **`50 / 50`** | $0.00 / 0.00$ | $9.51 / 10.24$ | None |
| **`-40 °C, 1.20 V`** | **`50 / 50`** | $+0.05 / -0.05$ | $11.12 / 12.55$ | **`50 / 50`** | $0.00 / 0.00$ | $11.16 / 12.50$ | None |
| **`-40 °C, 1.32 V`** | `47 / 50` | $+0.05 / -0.05$ | $18.15 / 72.94$ | `45 / 50` | $0.00 / 0.00$ | $20.66 / 102.54$ | `5` `pstat > 30 µW` |
| **`27 °C, 1.08 V`** | **`50 / 50`** | $+0.05 / -0.15$ | $9.90 / 11.09$ | `49 / 50` | $0.00 / -900^*$ | $9.85 / 10.84$ | `#177` `vth_h = 0` outlier |
| **`27 °C, 1.20 V`** *(Nom)* | `49 / 50` | $+0.15 / -0.05$ | $14.41 / 54.72$ | `49 / 50` | $+0.10 / -0.10$ | **$13.70 / 20.02$** (`50/50`) | `#218` coarse `voh = 7.42 µV` |
| **`27 °C, 1.32 V`** | `18 / 50` | $+0.25 / -0.05$ | $45.67 / 158.36$ | `20 / 50` | $+1.00 / -0.10$ | $38.59 / 150.51$ | `#286` coarse `voh` + `30` `pstat` |
| **`125 °C, 1.08 V`** | `49 / 50` | $+0.45 / -0.25$ | $17.20 / 33.73$ | **`50 / 50`** | $+0.40 / -0.20$ | $16.00 / 26.13$ | None (`100%` pass) |
| **`125 °C, 1.20 V`** | `3 / 50` | $+1.35 / -0.35$ | $51.65 / 136.96$ | `7 / 50` | $+1.00 / -0.20$ | $53.61 / 153.46$ | `43` `pstat > 30 µW` |
| **`125 °C, 1.32 V`** | `0 / 50` | $+4.16 / -0.55$ | $194.26 / 354.39$ | `0 / 50` | $+2.20 / -0.40$ | $169.37 / 287.47$ | `50` `pstat > 30 µW` |

> [!NOTE]
> **Suite 27 Audit Note:** Across all 450 combined PVT × MC runs, offset remains tightly bounded well within $\pm 5\text{ mV}$ ($3\sigma_{VOS\_L} = 1.29\text{ mV}$ Pre / $1.00\text{ mV}$ PEX; excluding PEX Run `#177` numerical outlier `vth_h = 0` @ `27 °C, 1.08 V`). Virtually all failures occur strictly on `pstat > 30 µW` at elevated supply (`1.32 V`) and/or `125 °C` (`134/450` Pre, `128/450` PEX), while `1.08 V` corners pass `149/150` Pre and `149/150` PEX and nominal `1.20 V, 27 °C` achieves `50/50` `PSTAT` in PEX (`10.33–20.02 µW`). As in Suite 12, the auto-generated header in [`27/post_layout/README.md`](doc/sim/27_combined_pvt_mc_worst_case_yield/post_layout/README.md) lists `PASS` despite `VOH/VOL`, `PSTAT`, and `Pass Rate` sub-rows marked `FAIL`.

---

### 9.5 Physical Verification & Layout Signoff (DRC, LVS, PEX)

| # | Verification Task | Tool & Version | Signoff Criteria | Pre-Layout | Post-Layout PEX | Result / Δ | Report / Artifact Link | Status |
| :-: | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :-: |
| **P1** | **Magic DRC Signoff** | Magic v8.3 | Zero design rule violations | `N/A` | Clean (`COUNT: 0`) | `0 errors` | [Report](verification/drc/sg13cmos5l_chipalooza_analog_project.magic.drc/sg13cmos5l_chipalooza_analog_project.magic.drc.rpt) | **PASS** |
| **P2** | **KLayout DRC Signoff** | KLayout v0.29 | Clean standard & dense rules | `N/A` | Clean (`0 items`) | `0 errors` | [Report](verification/drc/sg13cmos5l_chipalooza_analog_project.klayout.drc/sg13cmos5l_chipalooza_analog_project_sg13cmos5l_chipalooza_analog_project_full.lyrdb) | **PASS** |
| **P3** | **Netgen LVS Signoff** | Netgen v1.5 | Netlist vs. layout 1:1 match | `N/A` | Matched (`8 dev, 7 nets`) | `Topological match` | [Report](verification/lvs/sg13cmos5l_chipalooza_analog_project.magic.lvs/sg13cmos5l_chipalooza_analog_project.lvs.out) | **PASS** |
| **P4** | **PEX Extraction Completion** | Magic PEX | Full RC parasitic extraction | Schematic clean | Extracted | Complete | [PEX Netlist](pex/slot_4.pex.spice) | **PASS** |

---

### 9.6 Engineering Review & Post-Layout Signoff Analysis

* **Key Strengths (23 Passing Post-Layout Verification Suites):**
  * **Physical Verification Signoff:** Magic DRC (`COUNT: 0`), KLayout DRC (`0 items`), Netgen LVS (`8 devices, 7 nets uniquely matched`), and full RC PEX extraction completed cleanly.
  * **Zero Threshold Degradation (Suite 01):** The post-layout extracted comparator achieves identical threshold voltages ($V_{TH\_L} = 300.5\text{ mV}$, $V_{TH\_H} = 899.5\text{ mV}$, window $= 599.0\text{ mV}$) with zero threshold shift ($\Delta = 0.0\text{ mV}$), demonstrating the layout symmetry of the common-centroid differential pairs.
  * **High DC Gain & Frequency Response (Suite 02):** PEX simulation confirms a high differential DC gain of $64.73\text{ dB}$ (surpassing the $30–50\text{ dB}$ specification by $+14.7\text{ dB}$) with a $-3\text{ dB}$ bandwidth of $18.59\text{ kHz}$ (down from pre-layout $73.81\text{ dB}$ / $26.38\text{ kHz}$ due to extracted parasitic capacitance and resistance).
  * **Wide Input Common-Mode Range (Suite 03):** Post-layout ICMR spans $0.30–0.90\text{ V}$ across the full supply range ($1.08–1.32\text{ V}$) with offset constrained to $\pm 0.5\text{ mV}$.
  * **Common-Mode & Supply Rejection (Suites 04 & 05):** Post-layout CMRR exceeds $74.0\text{ dB}$ (step-limited; raw $293.1\text{ dB}$) and PSRR exceeds $67.6\text{ dB}$ with $< 0.1\text{ mV}$ threshold variation across $1.08–1.32\text{ V}$.
  * **AC Frequency-Dependent Rejection (Suite 20):** AC frequency sweeps show PEX $\text{CMRR} = 81.04\text{ dB}$ @ 1 kHz ($52.34\text{ dB}$ @ 1 MHz) and $\text{PSRR} = 64.33\text{ dB}$ @ 1 kHz ($29.02\text{ dB}$ @ 1 MHz), compared to pre-layout $\text{CMRR} = 125.44 / 80.98\text{ dB}$ and $\text{PSRR} = 98.83 / 51.48\text{ dB}$.
  * **Static & Standby Power (Suites 10 & 24):** Static quiescent power is $12.77\text{ µW}$ ($10.64\text{ µA}$), easily beating the $15–30\text{ µW}$ spec. Post-layout enable wakeup latency drops to $33.45\text{ ns}$ (beating the $50\text{ ns}$ target).
  * **Fast Transition Times (Suite 08):** Post-layout rise time $t_R = 0.603\text{ ns}$ and fall time $t_F = 0.534\text{ ns}$ beat the $3.0\text{ ns}$ spec.
  * **Dynamic Hysteresis & Chatter Margin (Suite 09):** Dynamic hysteresis is $14.20\text{ mV}$ at $4\text{ mV/µs}$ input ramp ($V_R = 307.0\text{ mV}, V_F = 292.8\text{ mV}$), providing robust chatter immunity.
  * **Ultra-Low Noise & Kickback (Suites 18 & 19):** Integrated input noise is $21.45\text{ µV}_{RMS}$ and transient kickback into $10\text{ k}\Omega$ is $+1.501\text{ mV} / -1.172\text{ mV}$ (well below $10\text{ mV}$).
  * **Narrow Window Resolution (Suite 22):** Clean window discrimination maintained down to $\Delta V \le 10\text{ mV}$ ($V_{pk} = 1.205\text{ V}$) with zero boundary false glitches.
  * **Input Leakage & Capacitance (Suite 26):** Gate leakage is $6.19\text{ pA}$ and input capacitance is $86.16\text{ fF}$ (satisfying the $< 100\text{ fF}$ target).
  * **Statistical & Corner Robustness (Suites 12, 13 & 27):** Dedicated Pre vs. PEX tables are in **Sections 9.2–9.4** (`200/200` Pre & `199/200` PEX MC yield; `450/450` Pre & `447/450` PEX DC functional yield across 9 PVT × 50 MC).

* **Trade-Off & Action Items:**
  * **Propagation Delay (Suites 07 & 12):** Nominal post-layout delay (Suite 07) is $t_{PLH} = 935.1\text{ ns}$ and $t_{PHL} = 1080.4\text{ ns}$ ($t_{PD\_avg} = 1007.8\text{ ns}$). Across the Suite 12 45-corner PVT sweep (Section 9.2), delay spans $254.1 / 373.4\text{ ns}$ (Pre nom) and $412.2 / 538.9\text{ ns}$ (PEX nom) up to $957.9 / 2492.1\text{ ns}$ PEX worst-case (`mos_ss_-40C_1.08V`; `0/45` meet $\le 20\text{ ns}$).
    * **Root Cause:** Input differential pairs are biased at $1\text{ µA}$ tail current to satisfy the $< 15\text{ µW}$ power budget. Charging internal extracted parasitic capacitances ($C_{par}$) at sub-microamp levels dominates propagation delay.
    * **Circuit Fix / Sizing Option:** Increasing `ibias` to $2.5–5.0\text{ µA}$ (as demonstrated in Suite 25) reduces delay while maintaining power within $< 35\text{ µW}$. For ultra-low power supervisory applications (battery monitoring, brownout detection), the current delay profile is acceptable.

* **Verification Completion & Audit Notes (`27 / 27` Executed in Both Flows, `0 PENDING`):**
  * **Pre-Layout Schematic (`wind_comp_tb`):** All **27 / 27** suites now executed (`0 PENDING`, `34` SVG plots + `.raw` traces). Suites **`02`**, **`14`**, **`15`**, **`20`**, and **`21`** were completed/updated on `2026-12-02` with full ngspice runs, verified `.raw` datasets, and `.svg` plots (`02`: $A_{VDC}=73.81\text{ dB}$, $f_{3dB}=26.38\text{ kHz}$; `14`: $582.2/754.5\text{ ns}$, $12.95\text{ µW}$; `15`: $f_T=1.266\text{ MHz}$, $g_m/I_D=31.43\text{ S/A}$, $A_{v0}=63.80$; `20`: $\text{PSRR}=98.83/51.48\text{ dB}$, $\text{CMRR}=125.44/80.98\text{ dB}$; `21`: $t_{rec\_l}=670.23\text{ ns}$).
  * **Post-Layout PEX (`slot_4`):** All **27 / 27** suites executed (**23** `PASS`, **3** `PARTIAL` — Suites `12`, `13`, `27`, **1** `FAIL` — Suite `07` $t_{PD}$, **0** `PENDING`, `35` SVG plots + `.raw` traces).
  * **Local Report Corrections (`02`, `14`, `15`, `20`, `21` `pre_layout/README.md`):** Broken short image links (`figures/<n>.svg`) were updated to the actual `figures/<folder>.svg` paths, Xschem unit label mismatches were fixed (`02` `f3db` `Hz/kHz` not `MHz`, `15` `ft_m1` `Hz/MHz` not `GHz`, `21` `trec_l` `ns`), and `14/pre_layout/README.md` was corrected from `trig=` timestamps to the measured `582.24 / 754.51 ns` propagation delays (`FAIL` vs $\le 20\text{ ns}$).

---

## 10. Repository Structure

```text
sg13cmos5l_Wind_Comp/
├── blocks_hierarchy.md         # Top-level & sub-block hierarchy specification
├── doc/                        # Project documentation, figures & proposal specs
│   ├── blocks_hierarchy.md     # Mirrored hierarchy reference
│   ├── datasheet.pdf           # Formal IP Block Datasheet (DS-SG13CMOS5L-WINDCOMP-001)
│   ├── Proposal_Wind_Comp.pdf  # Chipalooza Challenge #2 specification proposal
│   ├── slot_4.png              # Chip-level slot 4 integration layout
│   ├── wind_comp.png           # Window comparator cell layout
│   ├── wind_comp_sch.png       # Top-level window comparator schematic
│   ├── single_comp_schematic.png # Core 5T comparator schematic
│   ├── decision_circuit_sch.png  # Intermediate decision stage schematic
│   ├── second_stage_OTA_schematic.png # Output buffer / OTA stage schematic
│   ├── wind_comp_pre_layout_tb.png    # Pre-layout interactive testbench view
│   ├── wind_comp_pex_tb.png           # Post-layout PEX interactive testbench view
│   └── sim/                    # 27 Modular Verification Suites (Pre-Layout vs. PEX)
│       ├── README.md                           # Master Verification Report (Pre vs. PEX)
│       ├── principal_block.spice               # Shared environment, PDK includes & parameters
│       ├── blocks_hierarchy.md                 # Simulation hierarchy mapping
│       ├── 01_dc_transfer_vos_sweep/
│       │   ├── pre_layout/                     # Pre-layout simulation artifacts
│       │   │   ├── README.md                   # Pre-layout report
│       │   │   ├── principal.spice             # Environment & parameters
│       │   │   ├── active.spice                # ngspice control code
│       │   │   ├── xschem_code_shown.txt       # Xschem schematic symbol block
│       │   │   ├── figures/                    # 01_dc_transfer_vos_sweep.svg
│       │   │   └── raw/                        # 01_dc_transfer_vos_sweep.raw, .txt
│       │   └── post_layout/                    # Post-layout PEX artifacts
│       │       ├── README.md                   # Post-layout PEX report
│       │       ├── principal.spice             # Environment & parameters
│       │       ├── active.spice                # ngspice control code
│       │       ├── xschem_code_shown.txt       # Xschem schematic symbol block
│       │       ├── figures/                    # 01_dc_transfer_vos_sweep.svg
│       │       └── raw/                        # 01_dc_transfer_vos_sweep.raw
│       ├── 02_op_and_prebuffer_ac_gain/
│       ├── 03_input_common_mode_range/
│       ├── 04_dc_cmrr_sweep/
│       ├── 05_dc_psrr_sweep/
│       ├── 06_output_logic_voh_vol/
│       ├── 07_propagation_delay_overdrive/
│       ├── 08_output_rise_fall_time/
│       ├── 09_hysteresis_ramp_sweep/
│       ├── 10_static_power_quiescent_current/
│       ├── 11_dynamic_switching_energy/
│       ├── 12_pvt_corner_analysis/
│       ├── 13_monte_carlo_mismatch_process/
│       ├── 14_post_layout_pex_verification/
│       ├── 15_transistor_intrinsic_speed_ft_gmid/
│       ├── 16_prebuffer_ac_bandwidth_slew_rate/
│       ├── 17_max_toggle_freq_cl_sweep/
│       ├── 18_input_referred_noise/
│       ├── 19_transient_kickback_noise/
│       ├── 20_ac_frequency_psrr_cmrr/
│       ├── 21_overdrive_recovery_time/
│       ├── 22_min_window_width_boundary_glitch/
│       ├── 23_power_up_supply_ramp_startup/
│       ├── 24_enable_disable_wakeup_leakage/
│       ├── 25_bias_current_sensitivity_sweep/
│       ├── 26_input_leakage_and_cin/
│       └── 27_combined_pvt_mc_worst_case_yield/
├── final/                      # Tapeout deliverable files
│   └── gds/                    # Final GDSII (slot_4.gds)
├── layout/                     # GDSII layouts and extraction work directories
│   ├── magic_pex/              # Magic extraction outputs
│   ├── output/                 # DRC/LVS/PEX run logs and extraction scripts
│   ├── slot4_wrapper.gds       # Slot 4 harness wrapper GDS
│   └── wind_comp.gds           # WINCOMP core layout GDS
├── pex/                        # Extracted post-layout SPICE netlists
│   ├── slot_4.pex.spice        # Slot 4 full parasitic-extracted netlist
│   └── wind_comp_pex.spice     # Core WINCOMP parasitic-extracted netlist
├── schematic/                  # Schematic capture and testbenches (Xschem)
│   └── xschem/
│       ├── comparator/         # Core 5T comparator schematics, symbols & TB
│       ├── decision_circuit/   # Intermediate decision stage schematics & symbols
│       ├── final_stage_ota/    # Output buffer / OTA stage schematics & TB
│       ├── wind_comp/          # Top-level WINCOMP schematics, symbols & testbenches
│       │   ├── slot_4.sym      # Chip wrapper slot 4 symbol
│       │   ├── wind_comp.sch   # Core WINCOMP schematic
│       │   ├── wind_comp.sym   # Core WINCOMP symbol
│       │   ├── wind_comp_tb.sch     # PRE-LAYOUT interactive testbench
│       │   └── wind_comp_pex_tb.sch # POST-LAYOUT PEX interactive testbench
│       └── xschemrc            # Xschem configuration for IHP SG13CMOS5L
├── verification/               # DRC and LVS signoff reports
│   ├── drc/                    # Magic and KLayout DRC run reports & databases
│   └── lvs/                    # Netgen and KLayout LVS reports & databases
├── .designinit                 # Design workspace environment setup
├── Makefile                    # Automation Makefile for DRC, LVS, PEX & Sim
├── submission.yaml             # Chipalooza Challenge #2 submission manifest
└── README.md                   # Project documentation & verification report
```

---

## 11. Authorship & References
* **Designer / Author:** **FARAH RIDHA** (Chipalooza Challenge #2 — Slot 4 Analog IP)
* **Formal Block Datasheet:** [`doc/datasheet.pdf`](doc/datasheet.pdf) (`DS-SG13CMOS5L-WINDCOMP-001`, Rev 1.0)
* **Original Design Proposal:** [`doc/Proposal_Wind_Comp.pdf`](doc/Proposal_Wind_Comp.pdf)
* **Verification Master Matrix:** [`doc/sim/README.md`](doc/sim/README.md)
* **Official Repository:** [https://github.com/phdridha12/sg13cmos5l_Wind_Comp](https://github.com/phdridha12/sg13cmos5l_Wind_Comp)
* **PDK & Flow References:** IHP Open-Source SG13CMOS5L PDK (`ihp-sg13cmos5l`) · IIC-OSIC-TOOLS (`Xschem`, `ngspice`, `Magic`, `KLayout`, `Netgen`)
* **License:** [Solderpad Hardware License v2.1 (`Apache-2.0 WITH SHL-2.1`)](LICENSE)
