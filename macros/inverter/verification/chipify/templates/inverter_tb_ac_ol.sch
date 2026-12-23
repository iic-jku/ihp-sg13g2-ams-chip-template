v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Chipify Template for AC OL analysis - Inverter} 600 -1730 0 0 1 1 {}
N 1360 -1080 1360 -1040 {lab=VDD}
N 1360 -980 1360 -940 {lab=GND}
N 1000 -840 1000 -820 {lab=vin}
N 940 -840 1000 -840 {lab=vin}
N 1000 -840 1060 -840 {lab=vin}
N 1360 -840 1440 -840 {lab=vout}
N 1000 -760 1000 -740 {lab=GND}
N 1260 -840 1260 -820 {lab=vout}
N 1200 -840 1260 -840 {lab=vout}
N 1360 -840 1360 -820 {lab=vout}
N 1260 -840 1360 -840 {lab=vout}
N 1260 -760 1260 -740 {lab=GND}
N 1360 -760 1360 -740 {lab=GND}
N 1120 -940 1120 -880 {lab=VDD}
N 1120 -800 1120 -740 {lab=GND}
C {devices/code_shown.sym} 60 -1450 0 0 {name=NGSPICE
only_toplevel=true 
value="
.param VDD=\{\{ VDD \}\}
.temp \{\{ temp \}\}
.param Cload=\{\{ Cload \}\}
.options seed=\{\{ seed \}\}
.param Vcm=VDD/2
.param Rload=1k
.options savecurrents klu method=gear reltol=1e-4 abstol=1e-15 gmin=1e-15
.control

save all

* User Constants
let f_min = 0.1
let f_max = 10G
let fdc = 1

* AC Analysis
ac dec 101 $&const.f_min $&const.f_max

* Open-Loop Gain
let Aol = v(vout)/v(vin)
let Aol_dB = vdb(Aol)
let Aol_arg = 180/PI*cphase(Aol)

* Measurements
* DC open-loop gain
meas ac Adc_ol_dB find Aol_dB when frequency = fdc
print Adc_ol_dB

* 3dB cut-off frequency
let Aol_fc = Adc_ol_dB - 3
meas ac fc find frequency when Aol_dB = Aol_fc
print fc

* Unity Gain Bandwidth (Aol=1 or Aol_dB = 0dB)
meas ac UGB when Aol_dB=0  fall=1
print UGB

* Phase Margin at Aol=1 or Aol_dB = 0dB
meas ac arg_0dB find Aol_arg when Aol_dB=0
let PM = 180-abs(arg_0dB)
print PM

.endc
"}
C {title-3.sym} 0 0 0 0 {name=l2 author="Simon Dorrer" rev=1.0 lock=true}
C {devices/code_shown.sym} 1640 -1450 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value="
.lib cornerMOSlv.lib mos_\{\{ corner_mos \}\}
.lib cornerMOShv.lib mos_\{\{ corner_mos \}\}
.lib cornerHBT.lib hbt_typ
.lib cornerRES.lib res_typ
.lib cornerCAP.lib cap_typ
.lib cornerDIO.lib dio_tt
"}
C {devices/vsource.sym} 1360 -1010 0 0 {name=VDD value=\{VDD\}}
C {devices/gnd.sym} 1360 -940 0 0 {name=l3 lab=GND}
C {vdd.sym} 1360 -1080 0 0 {name=l7 lab=VDD}
C {devices/lab_pin.sym} 1440 -840 0 1 {name=l12 sig_type=std_logic lab=vout}
C {devices/vsource.sym} 1000 -790 0 1 {name=vin spice_ignore=False value="dc \{Vcm\} ac 1"
}
C {devices/lab_pin.sym} 940 -840 0 0 {name=l22 sig_type=std_logic lab=vin}
C {devices/gnd.sym} 1000 -740 0 0 {name=l26 lab=GND}
C {devices/gnd.sym} 1120 -740 0 0 {name=l1 lab=GND}
C {vdd.sym} 1120 -940 0 0 {name=l4 lab=VDD}
C {capa.sym} 1260 -790 0 0 {name=C1
m=1
value=\{Cload\}
footprint=1206
device="ceramic capacitor"
}
C {res.sym} 1360 -790 0 0 {name=R1
value=\{Rload\}
footprint=1206
device=resistor
m=1
spice_ignore=true}
C {devices/gnd.sym} 1260 -740 0 0 {name=l5 lab=GND}
C {devices/gnd.sym} 1360 -740 0 0 {name=l6 lab=GND}
C {inverter.sym} 1120 -840 0 0 {name=x1}
