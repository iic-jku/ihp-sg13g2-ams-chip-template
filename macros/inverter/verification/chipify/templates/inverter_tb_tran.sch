v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Chipify Template for transient analysis - Inverter} 740 -1730 0 0 1 1 {}
N 1380 -1080 1380 -1040 {lab=VDD}
N 1380 -980 1380 -940 {lab=GND}
N 980 -840 980 -820 {lab=vin}
N 920 -840 980 -840 {lab=vin}
N 980 -840 1040 -840 {lab=vin}
N 1380 -840 1460 -840 {lab=vout}
N 980 -760 980 -740 {lab=GND}
N 1260 -840 1260 -820 {lab=vout}
N 1380 -840 1380 -820 {lab=vout}
N 1260 -840 1380 -840 {lab=vout}
N 1180 -840 1260 -840 {lab=vout}
N 1260 -760 1260 -740 {lab=GND}
N 1380 -760 1380 -740 {lab=GND}
N 1100 -940 1100 -880 {lab=VDD}
N 1100 -800 1100 -740 {lab=GND}
C {devices/code_shown.sym} 80 -1370 0 0 {name=NGSPICE
only_toplevel=true 
value="
.param VDD=\{\{ VDD \}\}
.temp \{\{ temp \}\}
.param Cload=\{\{ Cload \}\}
.options seed=\{\{ seed \}\}
.csparam VDD=VDD
.param Vcm=VDD/2
.param Rload=1k
.options savecurrents klu method=gear reltol=1e-4 abstol=1e-15 gmin=1e-15
.control

save all

* Transient Analysis
tran 1u 5m

* Measurements
meas tran vin_peak MAX v(vin)
meas tran vout_peak MAX v(vout)

let Adm = vout_peak / vin_peak
let Adm_dB = vdb(Adm)
print Adm_dB

meas tran vout_pp_max MAX v(vout)
meas tran vout_pp_min MIN v(vout)
let vout_pp = vout_pp_max - vout_pp_min
print vout_pp

.endc
"}
C {title-3.sym} 0 0 0 0 {name=l2 author="Simon Dorrer" rev=1.0 lock=true}
C {devices/vsource.sym} 1380 -1010 0 0 {name=VDD value=\{VDD\}}
C {devices/gnd.sym} 1380 -940 0 0 {name=l3 lab=GND}
C {vdd.sym} 1380 -1080 0 0 {name=l7 lab=VDD}
C {devices/lab_pin.sym} 1460 -840 0 1 {name=l12 sig_type=std_logic lab=vout}
C {devices/vsource.sym} 980 -790 0 1 {name=vsine spice_ignore=False value="sin(\{Vcm\} 10m 1k)"
}
C {devices/lab_pin.sym} 920 -840 0 0 {name=l22 sig_type=std_logic lab=vin}
C {devices/gnd.sym} 980 -740 0 0 {name=l26 lab=GND}
C {devices/code_shown.sym} 1630 -1410 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value="
.lib cornerMOSlv.lib mos_\{\{ corner_mos \}\}
.lib cornerMOShv.lib mos_\{\{ corner_mos \}\}
.lib cornerHBT.lib hbt_typ
.lib cornerRES.lib res_typ
.lib cornerCAP.lib cap_typ
.lib cornerDIO.lib dio_tt
"}
C {devices/gnd.sym} 1100 -740 0 0 {name=l1 lab=GND}
C {vdd.sym} 1100 -940 0 0 {name=l4 lab=VDD}
C {capa.sym} 1260 -790 0 0 {name=C1
m=1
value=\{Cload\}
footprint=1206
device="ceramic capacitor"
}
C {res.sym} 1380 -790 0 0 {name=R1
value=\{Rload\}
footprint=1206
device=resistor
m=1
spice_ignore=true}
C {devices/gnd.sym} 1260 -740 0 0 {name=l5 lab=GND}
C {devices/gnd.sym} 1380 -740 0 0 {name=l6 lab=GND}
C {inverter.sym} 1100 -840 0 0 {name=x1}
