v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Chipify Template for AC OL analysis - Inverter} 600 -1730 0 0 1 1 {}
N 1570 -940 1570 -900 {lab=VDD}
N 1570 -840 1570 -800 {lab=GND}
N 1210 -700 1210 -680 {lab=vin}
N 1150 -700 1210 -700 {lab=vin}
N 1210 -700 1270 -700 {lab=vin}
N 1570 -700 1650 -700 {lab=vout}
N 1210 -620 1210 -600 {lab=GND}
N 1470 -700 1470 -680 {lab=vout}
N 1410 -700 1470 -700 {lab=vout}
N 1570 -700 1570 -680 {lab=vout}
N 1470 -700 1570 -700 {lab=vout}
N 1470 -620 1470 -600 {lab=GND}
N 1570 -620 1570 -600 {lab=GND}
N 1330 -800 1330 -740 {lab=VDD}
N 1330 -660 1330 -600 {lab=GND}
C {devices/code_shown.sym} 270 -1310 0 0 {name=NGSPICE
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
C {devices/code_shown.sym} 1850 -1310 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value="
.lib cornerMOSlv.lib mos_\{\{ corner_mos \}\}
.lib cornerMOShv.lib mos_\{\{ corner_mos \}\}
.lib cornerHBT.lib hbt_typ
.lib cornerRES.lib res_typ
.lib cornerCAP.lib cap_typ
.lib cornerDIO.lib dio_tt
"}
C {devices/vsource.sym} 1570 -870 0 0 {name=VDD value=\{VDD\}}
C {devices/gnd.sym} 1570 -800 0 0 {name=l3 lab=GND}
C {vdd.sym} 1570 -940 0 0 {name=l7 lab=VDD}
C {devices/lab_pin.sym} 1650 -700 0 1 {name=l12 sig_type=std_logic lab=vout}
C {devices/vsource.sym} 1210 -650 0 1 {name=vin spice_ignore=False value="dc \{Vcm\} ac 1"
}
C {devices/lab_pin.sym} 1150 -700 0 0 {name=l22 sig_type=std_logic lab=vin}
C {devices/gnd.sym} 1210 -600 0 0 {name=l26 lab=GND}
C {devices/gnd.sym} 1330 -600 0 0 {name=l1 lab=GND}
C {vdd.sym} 1330 -800 0 0 {name=l4 lab=VDD}
C {capa.sym} 1470 -650 0 0 {name=C1
m=1
value=\{Cload\}
footprint=1206
device="ceramic capacitor"
}
C {res.sym} 1570 -650 0 0 {name=R1
value=\{Rload\}
footprint=1206
device=resistor
m=1
spice_ignore=true}
C {devices/gnd.sym} 1470 -600 0 0 {name=l5 lab=GND}
C {devices/gnd.sym} 1570 -600 0 0 {name=l6 lab=GND}
C {inverter.sym} 1330 -700 0 0 {name=x1}
