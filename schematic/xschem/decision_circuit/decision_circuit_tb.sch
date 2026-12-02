v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 540 -115 840 -115 {}
L 4 540 -355 540 -115 {}
L 4 245 -530 1365 -530 {}
L 4 5 -530 245 -530 {}
L 4 540 -115 840 -115 {}
L 4 255 -530 1375 -530 {}
L 4 15 -530 255 -530 {}
L 4 315 -690 315 -530 {}
L 4 315 -710 315 -690 {}
L 4 315 -710 1135 -710 {}
L 4 695 -710 695 -530 {}
L 4 1135 -710 1375 -710 {}
L 4 1375 -710 1375 -530 {}
L 4 5 -640 315 -640 {}
L 4 5 -640 5 -530 {}
L 4 5 -530 25 -530 {}
L 4 895 -710 895 -660 {}
L 4 865 -630 895 -660 {}
L 4 895 -660 925 -630 {}
L 4 925 -640 925 -630 {}
L 4 915 -630 925 -630 {}
L 4 865 -640 865 -630 {}
L 4 865 -630 875 -630 {}
L 4 905 -620 905 -580 {}
L 4 905 -620 905 -580 {}
L 4 905 -620 915 -620 {}
L 4 925 -610 925 -600 {}
L 4 905 -600 925 -600 {}
L 4 905 -600 915 -600 {}
L 4 915 -600 925 -580 {}
L 4 915 -620 920 -620 {}
L 4 920 -620 925 -615 {}
L 4 925 -615 925 -610 {}
L 4 875 -620 890 -620 {}
L 4 870 -615 875 -620 {}
L 4 870 -615 870 -585 {}
L 4 870 -585 875 -580 {}
L 4 875 -580 890 -580 {}
L 4 890 -580 895 -585 {}
L 4 895 -615 895 -585 {}
L 4 890 -620 895 -615 {}
L 4 540 -390 540 -355 {}
L 4 540 -390 920 -390 {}
L 4 920 -390 920 -115 {}
L 4 840 -115 920 -115 {}
T {d01_dec_dc_transfer_hysteresis

d02_dec_op_bias_gm_gds

d03_dec_transient_step_speed

d04_dec_shift_and_pvt_sensitivity
} 265 -490 0 0 0.25 0.25 {}
T {Please enable this one 
just in Sim 12, 13, 27} 1065 -640 0 0 0.5 0.5 {}
T {Use this command 
just for Sim 12, 13, 27} 15 -600 0 0 0.5 0.5 {}
N 705 -165 705 -135 {lab=vss}
N 745 -165 745 -135 {lab=shift}
N 795 -235 855 -235 {lab=vout}
N 725 -345 725 -305 {lab=vdd}
N 615 -255 655 -255 {lab=vota}
N 615 -205 655 -205 {lab=vota_n}
C {decision_circuit/decision_circuit.sym} 725 -235 0 0 {name=xdec1}
C {lab_pin.sym} 725 -345 0 1 {name=p1 lab=vdd}
C {lab_pin.sym} 615 -255 0 0 {name=p2 lab=vota}
C {lab_pin.sym} 855 -235 0 1 {name=p3 lab=vout}
C {lab_pin.sym} 615 -205 0 0 {name=p4 lab=vota_n}
C {lab_pin.sym} 705 -135 0 0 {name=p5 lab=vss}
C {lab_pin.sym} 745 -135 0 1 {name=p6 lab=shift}
C {code.sym} 255 -340 0 0 {name=d01 only_toplevel=false value="
Vvota vota 0 dc \{vcm_ota\} pwl(0 0.2 25u 1.1 50u 0.2)
.control
save all
set retraceplot
tran 50n 50u
meas tran vout_hi MAX v(vout)
meas tran vout_lo MIN v(vout)
let vmid_t = (vout_hi + vout_lo) / 2
meas tran t_fwd WHEN v(vout)=$&vmid_t FALL=1
meas tran t_rev WHEN v(vout)=$&vmid_t RISE=1
meas tran vt_fwd FIND v(vota) AT=$&t_fwd
meas tran vt_rev FIND v(vota) AT=$&t_rev
set vhi_t = $&vout_hi
set vlo_t = $&vout_lo
set vtf_t = $&vt_fwd
set vtr_t = $&vt_rev
alter @vvota_n[dc] = 0.2
dc Vvota 0.2 1.1 2m
meas dc vhi_off MAX v(vout)
meas dc vlo_off MIN v(vout)
let vmid_off = (vhi_off + vlo_off) / 2
meas dc vt_opp_lo WHEN v(vout)=$&vmid_off CROSS=1
let vo_lo = v(vout)
set vt_lo_val = $&vt_opp_lo
set dc_lo = $curplot
alter @vvota_n[dc] = 1.0
dc Vvota 0.2 1.1 2m
meas dc vhi_on MAX v(vout)
meas dc vlo_on MIN v(vout)
let vmid_on = (vhi_on + vlo_on) / 2
meas dc vt_opp_hi WHEN v(vout)=$&vmid_on CROSS=1
let vout_opp_lo = \{$dc_lo\}.vo_lo
let vt_opp_lo = $vt_lo_val
let vhyst_eff = vt_opp_lo - vt_opp_hi
let vout_hi = $vhi_t
let vout_lo = $vlo_t
let vt_fwd = $vtf_t
let vt_rev = $vtr_t
print vout_hi vout_lo vt_fwd vt_rev vt_opp_lo vt_opp_hi vhyst_eff
write dec_dc_hys.raw v(vota) vout_opp_lo v(vout)
plot vout_opp_lo v(vout) title "d01_dec_dc_transfer_hysteresis"
set hcopydevtype=svg
hardcopy @name\\\\.svg vout_opp_lo v(vout) title "d01_dec_dc_transfer_hysteresis"
.endc
"
spice_ignore=true}
C {code.sym} 355 -340 0 0 {name=2 only_toplevel=false value="
Vvota vota 0 dc \{vcm_ota\}
.control
save all @n.xdec1.xm2.nsg13_lv_nmos[gm] @n.xdec1.xm2.nsg13_lv_nmos[ids] @n.xdec1.xm2.nsg13_lv_nmos[vth] @n.xdec1.xm2.nsg13_lv_nmos[vds] @n.xdec1.xm2.nsg13_lv_nmos[gds]
op
let iq_dec = -i(Vdd)
let vout_dc = v(vout)
let gm_xm2 = @n.xdec1.xm2.nsg13_lv_nmos[gm]
let gds_xm2 = @n.xdec1.xm2.nsg13_lv_nmos[gds]
let id_xm2 = @n.xdec1.xm2.nsg13_lv_nmos[ids]
let av_xm2 = gm_xm2 / (gds_xm2 + 1e-15)
print iq_dec vout_dc gm_xm2 id_xm2 av_xm2
write dec_op_info.raw v(vout)
plot v(vout) title "d02_dec_op_bias_gm_gds"
set hcopydevtype=svg
hardcopy @name\\\\.svg v(vout) title "d02_dec_op_bias_gm_gds"
.endc
"
}
C {code.sym} 255 -190 0 0 {name=3 only_toplevel=false value="
Vin vin 0 dc \{vcm\}
.control
save all
alterparam vrise=0.05
foreach vv 1.08 1.32
  alterparam vdd=$vv
  foreach vcm_val 0.35 0.5 0.6 0.7 0.85
    alterparam vcm=$vcm_val
    reset
    save all
    dc Vin 0 $vv 1m
    let vmid = $vv / 2
    meas dc vth_l WHEN v(vout)=$&vmid RISE=1
    meas dc vth_h WHEN v(vout)=$&vmid FALL=1
    echo $vv $vcm_val $&vth_l $&vth_h >> @name\\\\.txt
  end
end
write @name\\\\.raw v(vin) v(vout) v(vl) v(vh)
plot v(vin) v(vout) v(vl) v(vh) title "03_input_common_mode_range"
set hcopydevtype=svg
hardcopy ../plots/@name\\\\.svg v(vin) v(vout) v(vl) v(vh) title "03_input_common_mode_range"
.endc
"
spice_ignore=true}
C {code.sym} 355 -190 0 0 {name=4 only_toplevel=false value="
Vin vin 0 dc \{vcm\}
.control
save all
alterparam vrise=0.05
alterparam vcm=0.35
reset
save all
dc Vin 0.25 0.35 100u
meas dc vt1 WHEN v(vout)=0.6 RISE=1
let vos1 = vt1 - 0.3
set vos1_val = $&vos1
alterparam vcm=0.85
reset
save all
dc Vin 0.75 0.85 100u
meas dc vt2 WHEN v(vout)=0.6 RISE=1
let vos1 = $vos1_val
let vos2 = vt2 - 0.8
let cmrr_db = 20 * log10(abs(0.5 / (vos2 - vos1 + 1e-15)))
print vos1 vos2 cmrr_db
write @name\\\\.raw v(vin) v(vout)
plot v(vin) v(vout) v(vl) title "04_dc_cmrr_sweep"
set hcopydevtype=svg
hardcopy ../plots/@name\\\\.svg v(vin) v(vout) v(vl) title "04_dc_cmrr_sweep"
.endc

"
spice_ignore=true}
C {devices/title.sym} 165 -30 0 0 {name=l1 author="Copyright 2025 IHP PDK Authors"}
C {devices/code.sym} 495 -660 0 0 {name=MODEL_pre_layout
only_toplevel=false
schname="tcleval([file rootname [file tail [xschem get schname]]])"
format="tcleval( @value )"
value="
.include $::PDK_ROOT/ihp-sg13g2/libs.ref/sg13g2_stdcell/spice/sg13g2_stdcell.spice
.include @schname\\\\.save
.control
op
write @schname\\\\.raw
.endc
"

place=header
}
C {devices/launcher.sym} 75 -670 0 0 {name=h3
descr="OP annotate" 
tclcommand="xschem annotate_op"
}
C {launcher.sym} 75 -710 0 0 {name=h5
descr=SimulateNGSPICE
tclcommand="
# Setup the default simulation commands if not already set up
# for example by already launched simulations.
save_params
set_sim_defaults
puts $sim(spice,1,cmd) 

# Change the Xyce command. In the spice category there are currently
# 5 commands (0, 1, 2, 3, 4). Command 3 is the Xyce batch
# you can get the number by querying $sim(spice,n)
set sim(spice,1,cmd) \{ngspice  \\"$N\\" -a\}

# change the simulator to be used (Xyce)
set sim(spice,default) 0

# Create FET .save file
exec mkdir -p $netlist_dir
write_data [save_params] $netlist_dir/[file rootname [file tail [xschem get current_name]]].save

# run netlist and simulation
xschem netlist
simulate
"}
C {simulator_commands.sym} 735 -650 0 0 {
name=Libs_Ngspice1
simulator=ngspice
only_toplevel=false
value="
.lib cornerMOSlv.lib mos_tt
.lib cornerMOShv.lib mos_tt
.lib cornerMOSCAP.lib moscap_tt
.lib cornerCAP.lib cap_typ
.lib cornerRES.lib res_typ
.lib cornerDIO.lib dio_tt
"
      }
C {launcher.sym} 75 -615 0 0 {name=h6
descr=SimulatePARALLEL
tclcommand="
set_sim_defaults
set sim(spice,1,cmd) \{ngspice \\"$N\\" -a\}
set sim(spice,default) 0

exec mkdir -p $netlist_dir
write_data [save_params] $netlist_dir/[file rootname [file tail [xschem get current_name]]].save

xschem netlist
set tb_path $netlist_dir/[file tail [xschem get current_name]]
exec python3 /foss/designs/skills/sg13cmos5l_Wind_Comp/testbenches/ngspice_parallel_mc.py $tb_path &
"
spice_ignore=true}
C {simulator_commands.sym} 935 -650 0 0 {
name=Libs_Ngspice_Mismatch1
simulator=ngspice
only_toplevel=false
value="
.lib cornerMOSlv.lib mos_tt_stat
.lib cornerMOShv.lib mos_tt_stat
.lib cornerMOSCAP.lib moscap_tt
.lib cornerCAP.lib cap_typ
.lib cornerRES.lib res_typ
.lib cornerDIO.lib dio_tt
"
      spice_ignore=true}
C {code.sym} 345 -660 0 0 {name=params only_toplevel=false value="
.param vdd=1.2 vss=0 tnom=27
.param vcm_ota=0.72 vshift=0 cload_dec=20f
.temp \{tnom\}
.option method=gear
.option savecurrents
Vdd vdd 0 dc \{vdd\}
Vss vss 0 dc \{vss\}
Vshift shift 0 dc \{vshift\}
Vvota_n vota_n 0 dc \{vcm_ota\}
Cload_dec vout 0 \{cload_dec\}
* Xschem instance (decision_circuit.sym template=xdec1): xdec1 vdd vota vout vota_n vss shift decision_circuit
"}
