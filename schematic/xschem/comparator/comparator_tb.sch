v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 645 -140 945 -140 {}
L 4 645 -380 645 -140 {}
L 4 250 -535 1370 -535 {}
L 4 10 -535 250 -535 {}
L 4 645 -140 945 -140 {}
L 4 260 -535 1380 -535 {}
L 4 20 -535 260 -535 {}
L 4 320 -695 320 -535 {}
L 4 320 -715 320 -695 {}
L 4 320 -715 1140 -715 {}
L 4 700 -715 700 -535 {}
L 4 1140 -715 1380 -715 {}
L 4 1380 -715 1380 -535 {}
L 4 10 -645 320 -645 {}
L 4 10 -645 10 -535 {}
L 4 10 -535 30 -535 {}
L 4 900 -715 900 -665 {}
L 4 870 -635 900 -665 {}
L 4 900 -665 930 -635 {}
L 4 930 -645 930 -635 {}
L 4 920 -635 930 -635 {}
L 4 870 -645 870 -635 {}
L 4 870 -635 880 -635 {}
L 4 910 -625 910 -585 {}
L 4 910 -625 910 -585 {}
L 4 910 -625 920 -625 {}
L 4 930 -615 930 -605 {}
L 4 910 -605 930 -605 {}
L 4 910 -605 920 -605 {}
L 4 920 -605 930 -585 {}
L 4 920 -625 925 -625 {}
L 4 925 -625 930 -620 {}
L 4 930 -620 930 -615 {}
L 4 880 -625 895 -625 {}
L 4 875 -620 880 -625 {}
L 4 875 -620 875 -590 {}
L 4 875 -590 880 -585 {}
L 4 880 -585 895 -585 {}
L 4 895 -585 900 -590 {}
L 4 900 -620 900 -590 {}
L 4 895 -625 900 -620 {}
L 4 645 -415 645 -380 {}
L 4 645 -415 1025 -415 {}
L 4 1025 -415 1025 -140 {}
L 4 945 -140 1025 -140 {}
T {d01_dec_dc_transfer_hysteresis

d02_dec_op_bias_gm_gds

d03_dec_transient_step_speed

d04_dec_shift_and_pvt_sensitivity
} 270 -495 0 0 0.25 0.25 {}
T {Please enable this one 
just in Sim 12, 13, 27} 1070 -645 0 0 0.5 0.5 {}
T {Use this command 
just for Sim 12, 13, 27} 20 -605 0 0 0.5 0.5 {}
N 850 -230 850 -200 {lab=ibias}
N 830 -220 830 -170 {lab=vss}
N 710 -310 750 -310 {lab=v-}
N 710 -250 750 -250 {lab=v+}
N 850 -360 850 -330 {lab=en}
N 830 -390 830 -340 {lab=vdd}
N 930 -280 970 -280 {}
C {code.sym} 260 -345 0 0 {name=d01 only_toplevel=false value="
Vvotap votap 0 pwl(0 0.45 25u 1.00 50u 0.45)
.control
save all
tran 50n 50u
let vdiff_out = v(vop) - v(vom)
meas tran vop_hi MAX v(vop)
meas tran vop_lo MIN v(vop)
meas tran t_fwd WHEN vdiff_out=0 RISE=1
meas tran t_rev WHEN vdiff_out=0 FALL=1
meas tran vt_fwd FIND v(votap) AT=$&t_fwd
meas tran vt_rev FIND v(votap) AT=$&t_rev
let vhyst_dec = vt_fwd - vt_rev
print vop_hi vop_lo vt_fwd vt_rev vhyst_dec
wrdata dec_dc_hys.txt v(votap) v(vop) v(vom)
plot v(vop) v(vom) vs v(votap) title "@name\\\\"
set hcopydevtype=svg
hardcopy @name\\\\.svg v(vop) v(vom) vs v(votap) title "@name\\\\"
.endc
"
}
C {code.sym} 360 -345 0 0 {name=2 only_toplevel=false value="
Vin vin 0 dc \{vl\} ac 1
.control
save all
op
ac dec 50 1 1G
let av_db = db(v(xcomp1.x2.net1))
meas ac avdc_db FIND av_db AT=10
let av_3db = avdc_db - 3
meas ac f3db WHEN av_db=$&av_3db FALL=1
print avdc_db f3db
write @name\\\\.raw av_db
plot av_db title "02_op_and_prebuffer_ac_gain"
set hcopydevtype=svg
hardcopy @name\\\\.svg av_db title "02_op_and_prebuffer_ac_gain"
.endc
"
spice_ignore=true}
C {code.sym} 260 -195 0 0 {name=3 only_toplevel=false value="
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
C {code.sym} 360 -195 0 0 {name=4 only_toplevel=false value="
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
C {devices/title.sym} 170 -35 0 0 {name=l1 author="Copyright 2025 IHP PDK Authors"}
C {devices/code.sym} 500 -665 0 0 {name=MODEL_pre_layout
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
C {devices/launcher.sym} 80 -675 0 0 {name=h3
descr="OP annotate" 
tclcommand="xschem annotate_op"
}
C {launcher.sym} 80 -715 0 0 {name=h5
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
C {simulator_commands.sym} 740 -655 0 0 {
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
C {launcher.sym} 80 -620 0 0 {name=h6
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
C {simulator_commands.sym} 940 -655 0 0 {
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
C {code.sym} 350 -665 0 0 {name=params only_toplevel=false value="
.lib cornerMOSlv.lib mos_tt
.include /foss/pdks/ihp-sg13g2/libs.ref/sg13g2_stdcell/spice/sg13g2_stdcell.spice
.param vdd=1.2 vss=0 tnom=27
.param vcm_ota=0.72 vshift=0 cload_dec=20f
.temp \{tnom\}
.option method=gear
.option savecurrents
.option filetype=ascii
.option color0=white
.option color1=black
.option hcopydevtype=svg
Vdd vdd 0 dc \{vdd\}
Vss vss 0 dc \{vss\}
Vshift shift 0 dc \{vshift\}
Vvotan votan 0 dc \{vcm_ota\}
Cload_p vop 0 \{cload_dec\}
Cload_n vom 0 \{cload_dec\}
* Instantiate cross-coupled decision pair (matching comparator x1/x2):
* xdec1 vdd votan vom vop vss shift decision_circuit
* xdec2 vdd votap vop vom vss shift decision_circuit
"}
C {comparator/comparator.sym} 830 -280 0 0 {name=x1}
C {lab_pin.sym} 830 -390 0 1 {name=p1 lab=vdd}
C {lab_pin.sym} 970 -280 0 1 {name=p2 lab=vout}
C {lab_pin.sym} 710 -310 0 0 {name=p3 lab=v-}
C {lab_pin.sym} 710 -250 0 0 {name=p4 lab=v+}
C {lab_pin.sym} 850 -200 0 1 {name=p5 lab=ibias}
C {lab_pin.sym} 830 -170 0 1 {name=p6 lab=vss}
C {lab_pin.sym} 850 -360 0 1 {name=p7 lab=en}
