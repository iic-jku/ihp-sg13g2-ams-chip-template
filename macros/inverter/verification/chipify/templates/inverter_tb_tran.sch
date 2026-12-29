v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Chipify Template for transient analysis - Inverter} 740 -1730 0 0 1 1 {}
N 1580 -930 1580 -890 {lab=VDD}
N 1580 -830 1580 -790 {lab=GND}
N 1180 -690 1180 -670 {lab=vin}
N 1120 -690 1180 -690 {lab=vin}
N 1180 -690 1240 -690 {lab=vin}
N 1580 -690 1660 -690 {lab=vout}
N 1180 -610 1180 -590 {lab=GND}
N 1460 -690 1460 -670 {lab=vout}
N 1580 -690 1580 -670 {lab=vout}
N 1460 -690 1580 -690 {lab=vout}
N 1380 -690 1460 -690 {lab=vout}
N 1460 -610 1460 -590 {lab=GND}
N 1580 -610 1580 -590 {lab=GND}
N 1300 -790 1300 -730 {lab=VDD}
N 1300 -650 1300 -590 {lab=GND}
C {devices/code_shown.sym} 280 -1220 0 0 {name=NGSPICE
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
C {devices/vsource.sym} 1580 -860 0 0 {name=VDD value=\{VDD\}}
C {devices/gnd.sym} 1580 -790 0 0 {name=l3 lab=GND}
C {vdd.sym} 1580 -930 0 0 {name=l7 lab=VDD}
C {devices/lab_pin.sym} 1660 -690 0 1 {name=l12 sig_type=std_logic lab=vout}
C {devices/vsource.sym} 1180 -640 0 1 {name=vsine spice_ignore=False value="sin(\{Vcm\} 10m 1k)"
}
C {devices/lab_pin.sym} 1120 -690 0 0 {name=l22 sig_type=std_logic lab=vin}
C {devices/gnd.sym} 1180 -590 0 0 {name=l26 lab=GND}
C {devices/code_shown.sym} 1830 -1220 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value="
.lib cornerMOSlv.lib mos_\{\{ corner_mos \}\}
.lib cornerMOShv.lib mos_\{\{ corner_mos \}\}
.lib cornerHBT.lib hbt_typ
.lib cornerRES.lib res_typ
.lib cornerCAP.lib cap_typ
.lib cornerDIO.lib dio_tt
"}
C {devices/gnd.sym} 1300 -590 0 0 {name=l1 lab=GND}
C {vdd.sym} 1300 -790 0 0 {name=l4 lab=VDD}
C {capa.sym} 1460 -640 0 0 {name=C1
m=1
value=\{Cload\}
footprint=1206
device="ceramic capacitor"
}
C {res.sym} 1580 -640 0 0 {name=R1
value=\{Rload\}
footprint=1206
device=resistor
m=1
spice_ignore=true}
C {devices/gnd.sym} 1460 -590 0 0 {name=l5 lab=GND}
C {devices/gnd.sym} 1580 -590 0 0 {name=l6 lab=GND}
C {inverter.sym} 1300 -690 0 0 {name=x1}
