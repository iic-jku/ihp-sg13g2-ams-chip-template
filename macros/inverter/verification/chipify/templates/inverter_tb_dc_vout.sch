v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Chipify Template for Output Voltage Swing analysis - Inverter} 520 -1730 0 0 1 1 {}
N 1520 -1000 1520 -960 {lab=VDD}
N 1520 -900 1520 -860 {lab=GND}
N 1160 -760 1160 -740 {lab=vin}
N 1100 -760 1160 -760 {lab=vin}
N 1160 -760 1220 -760 {lab=vin}
N 1520 -760 1600 -760 {lab=vout}
N 1160 -680 1160 -660 {lab=GND}
N 1420 -760 1420 -740 {lab=vout}
N 1360 -760 1420 -760 {lab=vout}
N 1420 -680 1420 -660 {lab=GND}
N 1520 -760 1520 -740 {lab=vout}
N 1420 -760 1520 -760 {lab=vout}
N 1520 -680 1520 -660 {lab=GND}
N 1280 -860 1280 -800 {lab=VDD}
N 1280 -720 1280 -660 {lab=GND}
C {devices/code_shown.sym} 260 -1150 0 0 {name=NGSPICE
only_toplevel=true 
value="
.param VDD=\{\{ VDD \}\}
.temp \{\{ temp \}\}
.param Cload=\{\{ Cload \}\}
.options seed=\{\{ seed \}\}
.csparam VDD=VDD
.param Vcm=VDD/2
.csparam Vcm=Vcm
.param Rload=1k
.options savecurrents klu method=gear reltol=1e-3 abstol=1e-15 gmin=1e-15
.control

save all

* DC Sweep
dc Vgsp 0 $&VDD 1m

* Measurement
meas dc Vgsp_at_Vcm when vout=Vcm
print Vgsp_at_Vcm

.endc
"}
C {title-3.sym} 0 0 0 0 {name=l2 author="Simon Dorrer" rev=1.0 lock=true}
C {devices/code_shown.sym} 1860 -1150 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value="
.lib cornerMOSlv.lib mos_\{\{ corner_mos \}\}
.lib cornerMOShv.lib mos_\{\{ corner_mos \}\}
.lib cornerHBT.lib hbt_typ
.lib cornerRES.lib res_typ
.lib cornerCAP.lib cap_typ
.lib cornerDIO.lib dio_tt
"}
C {devices/vsource.sym} 1520 -930 0 0 {name=VDD value=\{VDD\}}
C {devices/gnd.sym} 1520 -860 0 0 {name=l3 lab=GND}
C {vdd.sym} 1520 -1000 0 0 {name=l7 lab=VDD}
C {devices/lab_pin.sym} 1600 -760 0 1 {name=l12 sig_type=std_logic lab=vout}
C {devices/lab_pin.sym} 1100 -760 0 0 {name=l22 sig_type=std_logic lab=vin}
C {devices/gnd.sym} 1160 -660 0 0 {name=l26 lab=GND}
C {devices/gnd.sym} 1280 -660 0 0 {name=l1 lab=GND}
C {capa.sym} 1420 -710 0 0 {name=C1
m=1
value=\{Cload\}
footprint=1206
device="ceramic capacitor"
}
C {res.sym} 1520 -710 0 0 {name=R1
value=\{Rload\}
footprint=1206
device=resistor
m=1
spice_ignore=true}
C {vdd.sym} 1280 -860 0 0 {name=l4 lab=VDD}
C {devices/gnd.sym} 1420 -660 0 0 {name=l5 lab=GND}
C {devices/gnd.sym} 1520 -660 0 0 {name=l6 lab=GND}
C {devices/vsource.sym} 1160 -710 0 0 {name=Vgsp value=0
}
C {inverter.sym} 1280 -760 0 0 {name=x1
}
