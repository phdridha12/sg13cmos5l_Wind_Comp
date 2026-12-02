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
L 4 365 -830 365 -750 {}
L 4 365 -750 385 -730 {}
L 4 385 -730 395 -730 {}
L 4 395 -730 405 -750 {}
L 4 405 -770 405 -750 {}
L 4 405 -770 405 -750 {}
L 4 405 -750 415 -730 {}
L 4 415 -730 425 -730 {}
L 4 425 -730 445 -750 {}
L 4 445 -830 445 -750 {}
L 4 465 -830 505 -830 {}
L 4 485 -830 505 -830 {}
L 4 485 -830 485 -730 {}
L 4 465 -730 485 -730 {}
L 4 465 -730 505 -730 {}
L 4 495 -730 505 -730 {}
L 4 525 -830 525 -730 {}
L 4 525 -830 535 -830 {}
L 4 535 -830 575 -730 {}
L 4 575 -730 585 -730 {}
L 4 585 -830 585 -730 {}
L 4 605 -830 605 -730 {}
L 4 605 -830 635 -830 {}
L 4 635 -830 655 -820 {}
L 4 655 -820 665 -810 {}
L 4 665 -810 665 -750 {}
L 4 605 -730 635 -730 {}
L 4 635 -730 655 -740 {}
L 4 655 -740 665 -750 {}
L 4 685 -730 725 -730 {}
L 4 765 -730 795 -730 {}
L 4 755 -740 765 -730 {}
L 4 755 -810 755 -740 {}
L 4 755 -820 755 -810 {}
L 4 755 -820 765 -830 {}
L 4 765 -830 795 -830 {}
L 4 795 -830 805 -820 {}
L 4 795 -730 805 -740 {}
L 4 845 -830 875 -830 {}
L 4 835 -820 845 -830 {}
L 4 835 -820 835 -740 {}
L 4 835 -740 845 -730 {}
L 4 845 -730 875 -730 {}
L 4 875 -730 885 -740 {}
L 4 885 -820 885 -740 {}
L 4 875 -830 885 -820 {}
L 4 905 -830 905 -730 {}
L 4 905 -830 915 -830 {}
L 4 915 -830 945 -770 {}
L 4 945 -770 975 -830 {}
L 4 975 -830 985 -830 {}
L 4 985 -830 985 -730 {}
L 4 1015 -830 1015 -730 {}
L 4 1015 -830 1055 -830 {}
L 4 1055 -830 1065 -820 {}
L 4 1065 -820 1065 -780 {}
L 4 1055 -770 1065 -780 {}
L 4 1015 -770 1055 -770 {}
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
C {code.sym} 255 -340 0 0 {name=1 name=01_DC_Transfer_Characteristic_(VTC_Thresholds) only_toplevel=false value="
Vin vin 0 dc \{vcm\}
.control
save all
dc Vin 0 1.2 1m
meas dc vth_l WHEN v(vout)=0.6 RISE=1
meas dc vth_h WHEN v(vout)=0.6 FALL=1
let win_w = vth_h - vth_l
print vth_l vth_h win_w
write @name\\\\.raw v(vin) v(vout)
plot v(vin) v(vout) v(vh) v(vl) title "01_dc_transfer_vos_sweep"
set hcopydevtype=svg
hardcopy ../plots/@name\\\\.svg v(vin) v(vout) v(vh) v(vl) title "01_dc_transfer_vos_sweep"
.endc
"
}
C {code.sym} 355 -340 0 0 {name=2 only_toplevel=false value="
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
.param vdd=1.2 vss=0 vcm=0.6 vrise=0.3
.param vh=\{vcm+vrise\} vl=\{vcm-vrise\}
.param ibias=1u en=1.2 cload=100f rload=1G
.param fin=10k vamp=0.6 tnom=27
.param ac_vdd=0 ac_vss=0
.temp \{tnom\}
.option method=gear
.option savecurrents
.option filetype=ascii
.option color0=white
.option color1=black
.option hcopydevtype=svg
Vdd vdd 0 dc \{vdd\} ac \{ac_vdd\}
Vvh vh 0 dc \{vh\}
Cload vout 0 \{cload\}
Rload vout vss \{rload\}
Vvl vl 0 dc \{vl\} ac 0
Ibias vdd ibias dc \{ibias\}
Vss vss 0 dc \{vss\} ac \{ac_vss\}
Ven en 0 dc \{en\}
"

}
