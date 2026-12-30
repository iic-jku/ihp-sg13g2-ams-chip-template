# ihp-sg13g2 Counter

<p align="center">
  <a href="render/img/counter_top_white.png">
    <img src="render/img/counter_top_white.png" alt="Render of the ihp-sg13g2 counter layout (200um x 100um)" width=50%>
  </a>
  <br>
  <em>Render of the ihp-sg13g2 counter layout (200um x 100um).</em>
</p>


## Directory Structure

<details>
<summary>Show Directory Structure</summary>

```text
📁 counter/
├─ 📁 final/
│  ├─ 📁 gds/
│  │  └─ counter_top.gds
│  ├─ 📁 lef/
│  │  └─ counter_top.lef
│  ├─ 📁 lib/
│  │  ├─ 📁 nom_fast_1p32V_m40C/
│  │  ├─ 📁 nom_fast_1p65V_m40C/
│  │  ├─ 📁 nom_slow_1p08V_125C/
│  │  ├─ 📁 nom_slow_1p35V_125C/
│  │  ├─ 📁 nom_typ_1p20V_25C/
│  │  └─ 📁 nom_typ_1p50V_25C/
│  ├─ 📁 nl/
│  │  └─ counter_top.nl.v
│  ├─ 📁 pnl/
│  │  └─ counter_top.pnl.v
│  ├─ 📁 sdc/
│  │  └─ counter_top.sdc
│  ├─ 📁 sdf/
│  │  ├─ 📁 nom_fast_1p32V_m40C/
│  │  ├─ 📁 nom_fast_1p65V_m40C/
│  │  ├─ 📁 nom_slow_1p08V_125C/
│  │  ├─ 📁 nom_slow_1p35V_125C/
│  │  ├─ 📁 nom_typ_1p20V_25C/
│  │  └─ 📁 nom_typ_1p50V_25C/
│  ├─ 📁 spef/
│  │  └─ 📁 nom/
│  └─ 📁 vh/
│     └─ counter_top.vh
├─ 📁 flow/
│  ├─ 📁 eqy/                 # EQY script of make lec, its links, mutant netlists and work folder are .gitignore'd
│  │  └─ counter_top.eqy
│  ├─ 📁 final/               # .gitignore'd: important files are copied to counter/final/ (listed here to document LibreLane output folders)
│  │  ├─ 📁 def/              # Design Exchange Format: cell placement & routing (text-based)
│  │  ├─ 📁 gds/              # GDSII layout: final tape-out file
│  │  ├─ 📁 json_h/           # Yosys JSON headers: machine-readable netlist for internal scripts
│  │  ├─ 📁 klayout_gds/      # KLayout GDS: with extra visual-debug metadata
│  │  ├─ 📁 lef/              # Library Exchange Format: abstract pin & blockage view for P&R
│  │  ├─ 📁 lib/              # Liberty timing files: timing, power & area models
│  │  ├─ 📁 mag/              # Magic layout files: used for DRC & GDS generation
│  │  ├─ 📁 mag_gds/          # GDS generated/processed by Magic
│  │  ├─ 📁 nl/               # Netlist: gate-level Verilog after synthesis
│  │  ├─ 📁 odb/              # OpenDB: internal OpenROAD binary database (LEF+DEF combined)
│  │  ├─ 📁 pnl/              # Powered Netlist: gate-level Verilog with explicit VDD/VSS (for LVS)
│  │  ├─ 📁 render/           # Layout render images
│  │  ├─ 📁 sdc/              # Synopsys Design Constraints: clock periods & timing requirements
│  │  ├─ 📁 sdf/              # Standard Delay Format: timing delays for gate-level simulation
│  │  ├─ 📁 spef/             # Standard Parasitic Exchange Format: RC parasitics from layout
│  │  ├─ 📁 spice/            # SPICE netlist: for LVS & transistor-level simulation
│  │  ├─ 📁 vh/               # Verilog headers: for hierarchy management & simulation inclusion
│  │  ├─ metrics.csv          # Design metrics (area, power, timing slack, DRC/LVS): spreadsheet
│  │  └─ metrics.json         # Design metrics (area, power, timing slack, DRC/LVS): JSON summary
│  └─ 📁 librelane/
│     ├─ config.yaml
│     ├─ impl.sdc
│     ├─ pin_order.cfg
│     └─ signoff.sdc
├─ 📁 fpga/
│  ├─ 📁 arch/                # one fragment per FPGA architecture (ice40, ecp5)
│  ├─ 📁 icebreaker/          # per-board Makefile (device, programmer) and pin constraints
│  ├─ 📁 pico-ice/
│  ├─ 📁 ulx3s/
│  ├─ Makefile                # dispatcher, selects the board with BOARD=
│  ├─ dut.mk                  # RTL sources shared by all boards
│  ├─ fpga.mk                 # the shared flow
│  └─ README.md
├─ 📁 netlist/
│  ├─ 📁 nl/
│  │  └─ counter_top.nl.v
│  ├─ 📁 pnl/
│  │  └─ counter_top.pnl.v
│  ├─ 📁 spice/
│  │  └─ counter_top.spice
│  ├─ 📁 pex/
│  │  ├─ counter_top_klayout_pex_*.spice
│  │  └─ counter_top_magic_pex_*.spice
│  └─ 📁 xspice/
│     └─ counter_top.xspice
├─ 📁 render/
│  ├─ 📁 blender/
│  └─ 📁 img/
│     ├─ counter_top_black.png
│     ├─ counter_top_librelane.png
│     ├─ counter_top_netlist.svg
│     ├─ counter_top_rtl.svg
│     └─ counter_top_white.png
├─ 📁 rtl/
│  ├─ constants.sv
│  ├─ counter.sv
│  └─ counter_top.sv
├─ 📁 schematic/
│  └─ 📁 xschem/
│     ├─ counter_top.sym
│     ├─ counter_top_pex.sym
│     ├─ counter_top_rtl.sym
│     └─ xschemrc
├─ 📁 scripts/
│  ├─ check_pex_ports.py
│  ├─ sim_gl_power.tcl
│  ├─ spi2xspice.py
│  └─ verilog2sym.py
├─ 📁 testbenches/
│  ├─ 📁 cocotb/
│  │  ├─ counter_top_sdf.sv
│  │  ├─ counter_top_tb.gtkw
│  │  ├─ counter_top_tb.py
│  │  └─ counter_top_tb.surf.ron
│  ├─ 📁 verilog/
│  │  ├─ counter_top_tb.gtkw
│  │  ├─ counter_top_tb.surf.ron
│  │  └─ counter_top_tb.sv
│  └─ 📁 xschem/
│     ├─ 📁 plot_simulations/
│     │  ├─ 📁 data/
│     │  ├─ 📁 figures/
│     │  ├─ ngspice2python.py
│     │  └─ plot_counter_top.py
│     ├─ counter_top_tb_tran.sch
│     ├─ counter_top_tb_tran_rtl.sch
│     └─ xschemrc
├─ 📁 verification/
│  ├─ antenna_summary.rpt
│  ├─ antenna_violations.rpt
│  ├─ stapostpnr_summary.rpt
│  ├─ stapostpnr_nom_fast_1p32V_m40C_power.rpt
│  ├─ stapostpnr_nom_fast_1p65V_m40C_power.rpt
│  ├─ stapostpnr_nom_slow_1p08V_125C_power.rpt
│  ├─ stapostpnr_nom_slow_1p35V_125C_power.rpt
│  ├─ stapostpnr_nom_typ_1p20V_25C_power.rpt
│  ├─ stapostpnr_nom_typ_1p50V_25C_power.rpt
│  ├─ irdrop.rpt
│  ├─ drc.magic.rpt
│  ├─ drc.klayout.json
│  ├─ lvs.netgen.rpt
│  ├─ manufacturability.rpt
│  ├─ metrics.csv
│  ├─ metrics.json
│  ├─ run_summary.txt
│  ├─ sim_gl_power_cocotb.rpt
│  ├─ stat.rpt
│  ├─ yosys_post_dff.rpt
│  ├─ yosys_pre_techmap.rpt
│  └─ yosys_synth_check.rpt
├─ Makefile
└─ README.md
```

</details>


## Makefile Targets

### Show Available Targets

The default Make target is `help`, so running `make` prints usage and all available targets with short descriptions.

```sh
make
make help
```


### PDK Guard

Every target except `help`, `clean`, `run-summary` and `render-rtl` needs the `ihp-sg13g2` PDK. A wrong `$PDK`, for example `ihp-sg13cmos5l` from the sibling CMOS5L template, silently mixes technologies: LibreLane hardens against the wrong tech LEF and standard cells, the DRC and LVS inside the flow run against the wrong rule deck, and the results look valid. The Makefile therefore compares `$PDK` against `REQUIRED_PDK` once when it is parsed, before any target runs:

```sh
$ sak-pdk ihp-sg13cmos5l
$ make librelane
Makefile:25: *** PDK is "ihp-sg13cmos5l", but this macro needs "ihp-sg13g2". Run `sak-pdk ihp-sg13g2` in this shell and retry, or pass REQUIRED_PDK= to skip this check.  Stop.
```

The check is a parse-time conditional at the top of the Makefile, not a prerequisite of each target, so it costs nothing and cannot be forgotten when a target is added. `help` and `clean` are exempt, so the usage text and the cleanup still work under any PDK, and so are `run-summary`, which reads only the LibreLane run, and `render-rtl`, which reads only the RTL. `open` is not exempt: it launches Xschem, KLayout and Magic, which all read the selected PDK.

Switch the PDK with `sak-pdk ihp-sg13g2`, which also sets `PDKPATH`, `KLAYOUT_PATH`, `SPICE_USERINIT_DIR` and `STD_CELL_LIBRARY`. To run a single target against another PDK anyway, pass an empty `REQUIRED_PDK`:

```sh
make <target> REQUIRED_PDK=          # skip the check
make <target> REQUIRED_PDK=<pdk>     # require a different PDK
```


### Open the Design Files

Opens a file browser for this folder with `sak-open.py` from the [IIC-OSIC-TOOLS](https://github.com/iic-jku/IIC-OSIC-TOOLS), one button per design file, grouped by directory:

```sh
make open
```

Clicking a button launches the matching tool in the file's own directory, so Xschem finds its `simulations/` folder and KLayout its run outputs where they belong:

| File type | Tool |
| --- | --- |
| `.sch`, `.sym` | Xschem |
| `.gds`, `.gds.gz`, `.oas`, `.oas.gz` | KLayout in edit mode |
| `.mag` | Magic |
| `.vcd`, `.fst`, `.gtkw` | GTKWave |
| `.raw` | gaw (ngspice rawfile) |
| `.png`, `.pdf` | the desktop's handler (`xdg-open`) |
| `.sv`, `.svh`, `.v`, `.vh`, `.vhd`, `.vhdl`, `.spice`, `.cir`, `.sp`, `.cdl`, `.sdc`, `.lef`, `.lib`, `.tcl`, `.mk`, `.yaml`, `.json`, `.py`, `.qmd`, `.tex`, `.md` and `Makefile` | gvim |

Only these types get a button. Files with any other extension (`.sh`, `.svg`, `.pcf`, `.save`, `.rpt`, `.txt`, `.csv` and so on) are not listed.

Schematics and symbols that belong to one design unit share a single tabbed Xschem instance instead of one process per click. The unit is the nearest ancestor holding a `Makefile`, so this macro gets its own instance and every tab writes its netlists to the folder this macro's `xschemrc` pins, see [Xschem Configuration](../../README.md#xschem-configuration).

The tree is rescanned every 15 s, so files a running flow produces appear on their own and are highlighted for a minute. Generated directories are skipped by default: `runs/`, `sim_build/`, `obj_dir/`, `simulations/`, `__pycache__/`, `_freeze/` and `.git/`. The Xschem `simulations/` folder is one of them, so the `.raw` files show up only with `--all`. Pass extra options with `OPEN_ARGS`:

```sh
make open OPEN_ARGS=--all              # include the build outputs
make open OPEN_ARGS="--prune backups"  # skip one more directory name
```

At most 400 buttons are drawn at once, because each one is an X window, and what is left out is stated at the end of the list. That cap is easy to hit with `--all`: it pulls in roughly 19000 files at the top level and 5700 in the counter, against 66 in the inverter. Use `--all` from the folder you actually care about, or narrow it with `--prune`, rather than at the top level.

> [!NOTE]
> This target needs a display. Run it inside the container's VNC/noVNC desktop or over X11 forwarding. In a shell-only container it stops with `cannot open a window`. The `.png` and `.pdf` buttons hand the file to the desktop's registered handler, so those two need the full VNC/noVNC session and do not work over a bare X forward.


### Linting

To lint the Verilog/SystemVerilog source files with [Verilator](https://www.veripool.org/verilator/), run:

```sh
make lint-verilog                # lint the full counter_top design
make lint-verilog CELL=counter   # lint the standalone counter cell
make lint-verilog-all            # lint counter and counter_top in sequence
```

When `CELL=counter_top` (the default), all synthesis sources (`constants.sv`, `counter.sv`, `counter_top.sv`) are passed to Verilator.
For a single cell, `constants.sv` is always included first so the shared `` `COUNTER_MAX_DEFAULT `` and `` `CLK_FREQ_DEFAULT `` macros are in scope.

[`rtl/constants.sv`](rtl/constants.sv) implements these constants as `` `define `` macros instead of a SystemVerilog package, because the Verilog frontend of Yosys 0.64 cannot parse `import pkg::*;` in a module header.
Macros have no scope, so the file has to be compiled **before** any module that references them.
That is why it is the first entry of `MODULES_SIM`, `_SIM_SRCS`, and `_LINT_SRCS` in the `Makefile`.

The `lint-verilog-all` target runs these lint checks in sequence:

1. `make lint-verilog CELL=counter`
2. `make lint-verilog` (default: `counter_top`)

This is also the lint step used by `make all`.


### Verification and Simulation

We use [cocotb](https://www.cocotb.org/), a Python-based testbench environment, and [Icarus Verilog](https://github.com/steveicarus/iverilog) for the verification of the macro.

The simulation targets are unified and accept an optional `CELL` variable (default: `counter_top`).
The waveform viewer can be changed with `WAVEFORM_VIEWER=<gtkwave|surfer>` (default: `gtkwave`).

> [!NOTE]
> In the current repository state, the provided Verilog, cocotb, and Xschem testbench/viewer files are for `counter_top`.
> Running simulation/view targets with another `CELL` requires corresponding testbench files (for example, `testbenches/verilog/<CELL>_tb.*`, `testbenches/cocotb/<CELL>_tb.py`, `testbenches/xschem/<CELL>_tb_tran.sch`, and `testbenches/xschem/<CELL>_tb_tran_rtl.sch`).

#### RTL Verilog Simulation

Compiles the RTL with Icarus Verilog and runs the simulation.
When `CELL=counter_top` (the default), the full `MODULES_SIM` source list is used and `testbenches/verilog/counter_top_tb.sv` is picked up.
For non-top cells, `constants.sv` is included first (so the shared `` `COUNTER_MAX_DEFAULT `` / `` `CLK_FREQ_DEFAULT `` macros are in scope), the RTL source is auto-selected as `rtl/<CELL>.sv` when present, otherwise `rtl/<CELL>.v`, and the testbench likewise as `testbenches/verilog/<CELL>_tb.sv` when present, otherwise `testbenches/verilog/<CELL>_tb.v`.
The waveform is written to `testbenches/verilog/` (e.g. `testbenches/verilog/counter_top_tb.vcd`):

```sh
make sim-rtl-verilog              # run counter_top RTL simulation
```

To view the waveform afterwards:

```sh
make sim-view-verilog                                  # view counter_top waveform
make sim-view-verilog WAVEFORM_VIEWER=surfer           # use Surfer instead
```

The simulation folder contains a pre-configured waveform layout file (`counter_top_tb.gtkw` for GTKWave, `counter_top_tb.surf.ron` for Surfer).
The view target loads it automatically together with the current `.vcd`, so signal formatting is preserved across runs.

#### RTL / GL cocotb Simulation

The cocotb testbench `testbenches/cocotb/counter_top_tb.py` is built like the testbenches of the [VLSI design course](https://iic-jku.github.io/vlsi-design/vlsi.html#sec-verification-anatomy):

- `driver()` applies one transaction, the values of `reset_n_i` and `enable_i`, per clock cycle right after the falling edge.
- `monitor()` runs in parallel with each test. At every falling edge it compares `counter_value_o` with the reference model in the class `Scoreboard`, then applies the inputs to the model.
- `Scoreboard` also counts functional coverage: each cycle falls into one of nine bins, the operation (reset, hold, count) crossed with the counter value (zero, between, `CTR_MAX`), which `report()` prints at the end of each test.

Four directed tests check that the reset clears the counter, also while `enable_i` is high, that the counter holds its value while `enable_i` is low, that it increments by 1 in every cycle, and that it wraps from `CTR_MAX` to 0 and also holds and resets there. `test_random` applies 40 rounds of a reset, a run to a random value or to `CTR_MAX`, and 20 random operations, and fails if a coverage bin stays empty. `CHECK=0` switches the checks off, and `CLK_PERIOD_NS` changes the clock.

```sh
make sim-rtl-cocotb               # run counter_top RTL cocotb simulation
make sim-rtl-cocotb SIM=verilator # run it on Verilator instead of Icarus Verilog
```

The RTL simulation also runs on [Verilator](https://www.veripool.org/verilator/) with `SIM=verilator`. The gate-level runs need Icarus Verilog, because Verilator cannot build the UDP models of the standard cells.

To run the gate-level (GL) cocotb simulation on the final netlist `final/nl/counter_top.nl.v` of the LibreLane run:

```sh
make sim-gl-cocotb                # gate-level simulation of counter_top
```

> [!NOTE]
> Gate-level simulation requires the latest implementation in `flow/final/` (and a `final/nl/counter_top.nl.v` copy via `make copy-final`).

A waveform file is generated under `testbenches/cocotb/sim_build/counter_top.fst`, by Verilator under `testbenches/cocotb/sim_build/dump.fst`.
To view it:

```sh
make sim-view-cocotb                                  # view counter_top waveform
make sim-view-cocotb WAVEFORM_VIEWER=surfer           # use Surfer instead
make sim-view-cocotb SIM=verilator                    # view the waveform of the Verilator run
```

The cocotb folder contains a pre-configured waveform layout file (`counter_top_tb.gtkw` for GTKWave, `counter_top_tb.surf.ron` for Surfer).
The view target loads it automatically together with the current `.fst`, so signal formatting is preserved across runs.

#### Timed Gate-Level cocotb Simulation

`sim-gl-sdf-cocotb` runs the same cocotb testbench on the final netlist with the cell and wire delays of the layout, the timing simulation of the [VLSI design course](https://iic-jku.github.io/vlsi-design/vlsi.html#sec-verification-gl-sdf). LibreLane writes one SDF (Standard Delay Format) file per STA corner, and `make copy-final` copies them to `final/sdf/<corner>/`. The wrapper `testbenches/cocotb/counter_top_sdf.sv` instantiates the netlist and annotates the SDF file with `$sdf_annotate()`, and Icarus Verilog compiles with `-gspecify` for the cell delays and `-ginterconnect` for the wire delays:

```sh
make sim-gl-sdf-cocotb                                                 # default corner nom_typ_1p50V_25C, typical delays
make sim-gl-sdf-cocotb SDF_CORNER=nom_slow_1p08V_125C SDF_TRIPLE=max  # slow corner, maximum delays
make sim-gl-sdf-cocotb SDF_CORNER=nom_fast_1p65V_m40C SDF_TRIPLE=min  # fast corner, minimum delays
```

Every delay in the SDF file is a `min:typ:max` triple, and `SDF_TRIPLE` selects the value that Icarus Verilog uses (`iverilog -T`). In the files of LibreLane the typical value is the mean of the other two. The log of a clean run shows:

- `SDF ERROR: ... Chosen value not defined` twice, for the `VOLTAGE` and `TEMPERATURE` lines of the header, which have no typical value (none with `SDF_TRIPLE=min` or `max`). Any other `SDF ERROR` means that a delay was not annotated.
- `SDF WARNING: ... TIMINGCHECK not supported` once per flip-flop. Icarus Verilog annotates the delays but checks no setup, hold, recovery or removal time, so a timing violation shows only if a flip-flop captures a wrong value. Signoff rests on STA (`verification/stapostpnr_summary.rpt`).

A clean log does not prove that the delays arrived. Open the waveform `testbenches/cocotb/sim_build/counter_top_sdf.fst` with `gtkwave` or `surfer` (`make sim-view-cocotb COCOTB_WAVE_TOP=counter_top_sdf`, then add the signals by hand, since the view file names those of `counter_top`) and check one path: the time from an edge of `clock_i` to the pin `CLK` of a flip-flop equals the sum of the `IOPATH` and `INTERCONNECT` delays along its clock path in the SDF file, each rounded to the 10 ps of the cell models (`` `timescale 1ns/10ps ``).

`make sim-gl-sdf-cocotb-overclock` checks without a waveform that the cell delays arrived. It does not see the wire delays of `-ginterconnect`: the cell delays alone fail the timed run at that period, so it also passes without them. At a clock period of `OVERCLOCK_PERIOD_NS` (0.5 ns), far below the delays of the netlist, the netlist without delays has to pass the testbench and the timed simulation has to fail it, with a failed test in `sim_build/results.xml`. A timed run whose SDF file was not annotated passes at any period, so the target fails on it. The timed simulation of `counter_top` passes at 2 ns and fails from 1 ns on at the typical corner, and at 0.5 ns at the typical, fast and slow corners. `sim-all` runs it before `sim-gl-sdf-cocotb`, so the waveform `counter_top_sdf.fst` it leaves behind is the one of the regular timed run.

In the netlist the clock tree delays the clock at every flip-flop, and an output follows the clock edge only after its clock-to-output delay. An input that changes at the rising edge of `clock_i` can reach a flip-flop before its clock does and be captured one cycle early, and an output sampled shortly after the edge can still show its old value, which the RTL never shows. The testbench therefore changes the inputs and samples the outputs at the falling edge.

#### Gate-Level Power Estimation

`sim-gl-power-cocotb` estimates the power of the final netlist from the switching activity of the gate-level cocotb simulation. It runs `sim-gl-cocotb`, converts the waveform to `testbenches/cocotb/sim_build/counter_top.vcd` with `fst2vcd`, and runs OpenSTA with `scripts/sim_gl_power.tcl` on the final views of the default corner `nom_typ_1p50V_25C`: the Liberty file of the standard cells, `final/nl/counter_top.nl.v`, `final/spef/nom/counter_top.nom.spef` and the SDC that LibreLane wrote for sign-off, `final/sdc/counter_top.sdc`. The report goes to `verification/sim_gl_power_cocotb.rpt`:

```sh
make sim-gl-power-cocotb
```

The waveform holds every pin of the netlist under its instance name, so `read_vcd` gives each pin the toggle rate and duty cycle of the simulation, and the target fails if a pin gets none (a waveform of another netlist or a wrong scope). The LibreLane reports `verification/stapostpnr_<corner>_power.rpt` run the same `report_power` without a simulation: OpenSTA assumes an activity of 0.1 per clock cycle on every input and propagates it through the logic.

The estimate has two limits:

- It is the mean over the whole testbench run. To estimate one operating mode, run a test that stays in that mode.
- The gate-level simulation has no delays, so glitches cost no power.

A bench that simulates a wrapper around `counter_top` names the wrapper in `COCOTB_WAVE_TOP`, since the waveform file carries its name, and the path of `counter_top` in it in `POWER_SCOPE`, with `/` between the levels. Both default to `counter_top`. Set them in the `Makefile` when every run of the bench uses the wrapper, and on the command line when only some runs do. `make sim-view-cocotb` opens the waveform of `COCOTB_WAVE_TOP` as well, but the view files `counter_top_tb.gtkw` and `counter_top_tb.surf.ron` name the signals under `counter_top`, so a wrapped waveform needs views of its own. The timed simulation of `SDF=1` runs the wrapper `counter_top_sdf`, so it also gives the power with the glitches, about 107 µW against about 104 µW without delays:

```sh
make sim-gl-power-cocotb SDF=1 COCOTB_WAVE_TOP=counter_top_sdf \
  POWER_SCOPE=counter_top_sdf/u_counter_top \
  POWER_RPT=testbenches/cocotb/sim_build/sim_gl_power_cocotb_sdf.rpt
```

#### RTL Xschem Simulation

Runs the RTL in the Xschem testbench `testbenches/xschem/<CELL>_tb_tran_rtl.sch`, before any LibreLane run. Ngspice simulates the testbench, and Icarus Verilog or Verilator runs the RTL inside it as the XSPICE code model `d_cosim`:

```sh
make sim-rtl-xschem                 # run counter_top RTL Xschem simulation with Icarus Verilog
make sim-rtl-xschem SIM=verilator   # the same with Verilator
make sim-rtl-xschem TB_RTL=<tb>     # run another testbench (default: <CELL>_tb_tran_rtl)
make build-rtl-xschem [SIM=...]     # only compile the RTL and write its d_cosim model
```

The target runs `build-rtl-xschem`, netlists the testbench and runs `ngspice -b` on it, like `sim-gl-xschem`. `build-rtl-xschem` compiles the RTL (`MODULES_SIM`, or `constants.sv` and the cell for another `CELL`) into `testbenches/xschem/simulations/` and writes the matching model to `simulations/<CELL>_rtl.model`, `.model <CELL>_rtl d_cosim simulation="ivlng" sim_args=["<CELL>.vvp"]` for Icarus Verilog or `.model <CELL>_rtl d_cosim simulation="./<CELL>.so"` for Verilator. It runs `symbol-check-rtl` first, which compiles the RTL with Icarus Verilog for the port check, also with `SIM=verilator`. The RTL has no `` `timescale ``, and without one Icarus Verilog counts in seconds, so the Icarus build passes `+timescale+1ns/1ps` in the command file `simulations/timescale.f`. The Verilator build runs `ngspice -- vlnggen` (the `--` ends the options of ngspice) and renames the library to `<CELL>.so`, since `vlnggen` names it after the first source ending in `.v`, or `.so` without one. Both simulators give the same results on this testbench. Icarus Verilog stays the default, because in a reduced test deck ngspice 47 dropped one output change of a Verilator counter.

The DUT is the symbol `schematic/xschem/counter_top_rtl.sym`. Its `format` writes the instance as `A1 [ <inputs> ] [ <outputs> ] counter_top_rtl`, with the ports in the order of the module header and each vector MSB first, so the pin is `counter_value_o[7..0]` and the testbench bus `b[7..0]`. Ngspice only warns about a pin count that does not match the port and runs on, so `build-rtl-xschem` starts with `symbol-check-rtl` and stops when the symbol does not match the RTL, see [RTL Symbol](#rtl-symbol). Its `device_model` is `.include counter_top_rtl.model`, so the last build decides the simulator. The `d_cosim` ports are digital, so Ngspice inserts an `adc_bridge` or `dac_bridge` wherever one meets an analog net. The two `pre_set` lines at the top of the testbench's `.control` block set their models: one input threshold at 0.75 V, because a bridge sends `X` between `in_low` and `in_high` and Icarus Verilog counts 0 to `X` and `X` to 1 as two rising clock edges, and outputs from 0 to 1.5 V.

Like the gate-level testbench, it switches `reset_n` and `enable` half a clock cycle after a rising edge, so that no input changes together with the clock. It reads the counter three quarters of a clock cycle after the rising edges of cycles 10, 50, 150 and 200, expects 3, 3, 99 and 149, and ends with `quit 1` in a batch run otherwise, so the target fails on a missing timescale, a missing `.vvp`, a threshold band, swapped `reset_n` and `enable` pins, or an RTL that ignores `enable` or counts on the falling edge. Another `SIM` value stops `build-rtl-xschem` with an error.

> [!NOTE]
> In the GUI, the launchers **Build Icarus Verilog object** and **Build Verilator object** run `make build-rtl-xschem` with `SIM=icarus` or `SIM=verilator`. Click one of them before the first **Simulate** and again after every change of the RTL. Without a build, ngspice stops with `Could not find include file counter_top_rtl.model`.

#### Gate-Level Xschem Simulation

Runs the mixed-signal gate-level transient simulation testbench in `testbenches/xschem/<CELL>_tb_tran.sch`:

```sh
make sim-gl-xschem                # run counter_top gate-level Xschem simulation
make sim-gl-xschem CELL=<cell>    # run gate-level Xschem simulation for another cell
make sim-gl-xschem TB=<tb>        # run another testbench (default: <CELL>_tb_tran)
```

The testbench is selected with the `TB` variable, given without the `.sch` extension (default: `<CELL>_tb_tran`). All testbench schematics are located in `testbenches/xschem/`, and the generated netlists are written to `testbenches/xschem/simulations/`.

Every testbench pulls in a FET `.save` file through its `SAVE` code block (for example `.include counter_top_tb_tran.save`). That file lists the operating-point parameters of every transistor (`ids`, `gm`, `gds`, `vth` and so on), which the `annotate_fet_params` symbols and the `Annotate OP` launcher read back from the raw file. The include uses the bare file name, so it resolves inside `testbenches/xschem/simulations/`, where ngspice runs. Both `sim-gl-xschem` and the schematic's `Simulate` launcher write the file on every run, so it always matches the devices currently in the schematic and a fresh clone needs no manual export. Xschem's **IHP > Create FET .save file** menu entry writes the same file by hand.

The simulation runs in **batch mode**: the target netlists the testbench with `xschem netlist` and then invokes `ngspice -b` directly instead of using `xschem simulate`. `xschem simulate` would spawn an interactive ngspice in a terminal detached from `make`: the target would return immediately, the result would never be checked, and the process (with its X server) would leak. Running the simulator directly makes `make` block until the run finishes and see its exit status.

Because the run is headless, the `plot` commands in a testbench's `.control` block are a no-op and no plot windows appear. Every testbench instead exports its results with `wrdata` to `testbenches/xschem/plot_simulations/data/`, from where they are plotted with `sim-view-xschem`.

> [!NOTE]
> This flow expects the generated XSPICE model in `netlist/xspice/`. It is generated automatically by `make build-top` (right after `copy-netlist`), so it always matches the current LibreLane run. To regenerate it manually, run:
>
> ```sh
> make generate-xspice
> ```

#### View Xschem Simulation Results

After an Xschem simulation has completed, plot the results with the script selected by `SCRIPT`, given without the `.py` extension (default: `plot_<CELL>`). `plot_counter_top.py` plots each of `counter_top_tb_tran` and `counter_top_tb_tran_rtl` whose data file exists:

```sh
make sim-view-xschem                      # run the default plotting script (plot_counter_top)
make sim-view-xschem SCRIPT=<scriptname>  # run another plotting script
```

The target runs `SHOW_PLOTS=1 python3 testbenches/xschem/plot_simulations/<SCRIPT>.py` and exports the figures and a CSV to `testbenches/xschem/plot_simulations/figures/`. Run through `sim-view-xschem`, the script additionally opens the plot windows when a display is available (e.g. the container's X/VNC session). Headless, only the figures are written.

> [!NOTE]
> `sim-view-xschem` is intentionally **not** called by `sim-all`. It opens an interactive plot window and must be called manually after the simulation has completed.

#### Run All Simulations

To run all simulation targets in sequence:

```sh
make sim-all
```

This executes the following targets in order:

1. `sim-rtl-verilog` (default: `counter_top`)
2. `sim-rtl-cocotb` (default: `counter_top`)
3. `sim-rtl-xschem` (default: `counter_top`)
4. `sim-gl-cocotb` (default: `counter_top`)
5. `sim-gl-sdf-cocotb-overclock` (default: `counter_top`)
6. `sim-gl-sdf-cocotb` (default: `counter_top`)
7. `sim-gl-power-cocotb` (`counter_top`)
8. `sim-gl-xschem` (default: `counter_top`)

> [!NOTE]
> The `sim-view-verilog` and `sim-view-cocotb` targets are intentionally **not** called by `sim-all`.
> Both open a waveform viewer GUI (GTKWave or Surfer), which blocks the shell until the window is closed.
> They are designed for interactive use and must be called manually after the simulation has completed.


### LibreLane Flow

Run the LibreLane flow with:

```sh
make librelane
```

Additional targets are available for different DRC configurations:

- `make librelane-nodrc`: run LibreLane without DRC checks
- `make librelane-magicdrc`: run LibreLane with only Magic DRC checks
- `make librelane-klayoutdrc`: run LibreLane with only KLayout DRC checks
- `make librelane-synth`: run LibreLane up to synthesis and its checks (Verilator lint, Yosys, unmapped cells), which takes seconds and finds RTL that does not synthesize before a full run

After the LibreLane flow completes successfully, the generated views are saved under `flow/final/`. `flow/final/` is included in `.gitignore`. `librelane-synth` saves none, so run the full flow again before the copy targets: `copy-reports` reads the last run and fails on a synthesis-only one after it has removed the reports of the earlier run and copied the Yosys reports, and `copy-final` and `copy-netlist` would copy the views of an older run from `flow/final/`.

To harden the macro on another standard cell library, see [Standard Cell Libraries](#standard-cell-libraries).


### View the Design

After completion, you can view the design using the OpenROAD GUI:

```sh
make librelane-openroad
```

Or using KLayout:

```sh
make librelane-klayout
```


### Copy Important Reports

To copy the Yosys synthesis checks, antenna reports, post-PnR timing summary, per-corner power reports, IR-drop report, Magic/KLayout DRC results, LVS report, manufacturability report, and the metrics of the run (`metrics.json` and `metrics.csv`, every count, slack and area the flow measured) from the latest run into `verification/`, run:

```sh
make copy-reports
```

This only works if at least one LibreLane run exists in `flow/librelane/runs/` and the latest run completed without errors. It first removes the reports and the run summary that are there, so that a copy that stops leaves no mix of two runs, and keeps the reports of the other targets in `verification/`. A DRC report comes only from a run with its DRC step (`librelane-magicdrc` has no KLayout DRC).


### Summarize the Run

To summarize the latest LibreLane run with `sak-run-summary.py` in `verification/run_summary.txt` (setup and hold slack per corner, the DRC, LVS, antenna and routing counts, the area, the slowest steps and the final views), run:

```sh
make run-summary
```

It fails on a non-zero DRC, LVS, antenna or routing count, on a setup or hold violation and on a run that wrote no final metrics. A `-` instead of a count means that the run skipped that check (`librelane-magicdrc` skips the KLayout DRC), so a run that LibreLane's `--to` stopped early can pass. `make build-top` runs it last, on the complete run it has just made, so the outputs of a failing run are copied before it stops. `make copy-reports` removes the run summary that is there, so run `run-summary` after it. `--max 0` lists every step, so the slowest steps are those of the whole run and not of its first 20.

The last line, `Warnings (worst corner)`, counts the pins above the maximum slew and the maximum capacitance in the worst corner. They fail neither the target nor the LibreLane run, so `clean` in the first line does not cover them. `checks.rpt` in each corner folder of `*-openroad-stapostpnr/` of the run lists the pins.


### Copy the Final Folders

To copy the latest GDS, LEF, LIB, NL, PNL, SDC, SDF, SPEF, and VH from `flow/final/` into `final/`, run:

```sh
make copy-final
```

This assumes the final folders exist under `flow/final/` after a successful LibreLane run.


### Copy the Final Netlist

To copy the latest SPICE, PNL, and NL files from `flow/final/` into `netlist/`, run:

```sh
make copy-netlist
```

This only works if the required final views exist in `flow/final/spice/`, `flow/final/pnl/`, and `flow/final/nl/`.


### Copy the Final Render

To copy the latest LibreLane render from `flow/final/render/` into `render/img/`, run:

```sh
make copy-render
```

This only works if the final render exists in `flow/final/render/`.


### Render Top Layout

Renders the final GDS from `final/gds/` with `sak-render.py` from the [IIC-OSIC-TOOLS](https://github.com/iic-jku/IIC-OSIC-TOOLS) and saves the two images `counter_top_black.png` and `counter_top_white.png` (2048 px wide, 4x oversampling) in the `render/img/` folder:

```sh
make render-gds
```

This only works if the final GDS exists in `final/gds/`, so run `make copy-final` first.


### Draw the RTL

Draws the RTL of a cell as a schematic with `sak-net2svg.py` from the [IIC-OSIC-TOOLS](https://github.com/iic-jku/IIC-OSIC-TOOLS) and saves it as `render/img/<CELL>_rtl.svg`, which opens in a browser:

```sh
make render-rtl                # counter_top, with the counter inside its box
make render-rtl CELL=counter   # the counter alone, with the default parameters of its module
```

<p align="center">
  <a href="render/img/counter_top_rtl.svg">
    <img src="render/img/counter_top_rtl.svg" alt="Schematic of the counter_top RTL: the inverter at reset_n_i, and inside the counter box the flip-flops, the incrementer, the comparator and the multiplexer" width=100%>
  </a>
</p>

The drawing shows the code as Yosys reads it, before the mapping to standard cells, with unused bits removed. It checks nothing, so it is not part of `make all`. Run it again after a change of the RTL.


### Draw the Gate-Level Netlist

Draws the gate-level netlist `netlist/nl/<CELL>.nl.v` as a schematic with the same script and saves it as `render/img/<CELL>_netlist.svg`:

```sh
make render-netlist
```

<p align="center">
  <a href="render/img/counter_top_netlist.svg">
    <img src="render/img/counter_top_netlist.svg" alt="Schematic of the counter_top gate-level netlist: the clock tree, the eight flip-flops with a tie cell at each reset, the logic between them, the hold buffers and the output buffers" width=100%>
  </a>
</p>

The drawing shows what LibreLane made of the RTL: the standard cells, the clock tree and the buffers. Cells that drive nothing are left out, such as fill and decap cells, antenna diodes and spare gates. It checks nothing, so it is not part of `make all`. Run it again after a new LibreLane run and `make copy-netlist`. The script gives its better layout at most 15 s, so a busy machine can place the same netlist in another way.


### Build FPGA

Emulates the macro on an FPGA. The flow supports three boards across two FPGA architectures, and `counter_top` is synthesized directly onto board pins, without a board-top wrapper:

| Board | FPGA | Toolchain |
| --- | --- | --- |
| pico-ice (default) | Lattice iCE40UP5K | Yosys -> nextpnr-ice40 -> icepack |
| iCEBreaker | Lattice iCE40UP5K | Yosys -> nextpnr-ice40 -> icepack |
| ULX3S | Lattice ECP5-85F | Yosys -> nextpnr-ecp5 -> ecppack |

To run the full flow (clean -> lint -> synthesis -> place-and-route -> bitstream) on the default board, run:

```sh
make build-fpga
```

This invokes `make -C fpga all`. `fpga/Makefile` is a dispatcher that forwards to the selected board, so individual steps and other boards are reached from `fpga/`:

```sh
make -C fpga synthesis                  # Yosys synthesis for the default board
make -C fpga pr                         # nextpnr place-and-route
make -C fpga gen_bitstream              # bitstream
make -C fpga flash_bitstream            # write it to the board's flash
make -C fpga BOARD=ulx3s all            # the whole flow on another board
```

> [!NOTE]
> IIC-OSIC-TOOLS carries the build chain for all three boards, so the bitstreams build inside the container. Only programming the board needs the host, since the container has no USB access: build the bitstream inside, then run `load_bitstream`/`flash_bitstream` from the host (`dfu-util` for the pico-ice, `iceprog` for the iCEBreaker, `openFPGALoader` for the ULX3S). See [`fpga/README.md`](fpga/README.md) for the toolchain notes, the pin assignments, and how to add a further board.


### Build Top

To build the macro with LibreLane, copy its reports, copy final folders, copy netlists, generate the XSPICE model, copy the render, render the final GDS, and summarize the run, run:

```sh
make build-top
```


### Design Rule Check (DRC) & Layout Versus Schematic (LVS)

The LibreLane flow already includes DRC and LVS checks with Magic and KLayout, and they are saved in the `verification/` folder.


### Build the Xschem Symbol

The macro is hardened by LibreLane, so it has no schematic, and Xschem's own "make symbol from a schematic" (key `a`) has nothing to work from. `schematic/xschem/<CELL>.sym` is written by hand instead, and the rest of the gate-level flow bends to it: `sak-pin-reorder.py` sorts the ports of the XSPICE model and of the extracted PEX netlists into its pin order, matching them by the `sim_pinname` property of each pin.

That makes the symbol a source file, not a build product, which is why no target regenerates it during a build. The testbench schematics wire to pin **coordinates**, and a pin one grid step off its wire floats silently: Xschem gives the net an auto-generated name, the netlist stays valid, and the simulation runs and produces the wrong answer. A build that moved pins would introduce exactly that failure. The work is therefore split over two targets, one to scaffold a symbol that does not exist yet, one to check the one that does.

#### Scaffold a New Symbol

```sh
make symbol-gl                  # write schematic/xschem/counter_top.sym
make symbol-gl CELL=<cellname>  # scaffold the symbol of another cell
make symbol-gl FORCE=1          # overwrite an existing symbol
```

`symbol-gl` reads the ports of the powered netlist `netlist/pnl/<CELL>.pnl.v` and writes a first-cut symbol with [`scripts/verilog2sym.py`](scripts/verilog2sym.py). Every port becomes a pin carrying its direction, its bus range and its `sim_pinname`:

```text
B 5 -2.5 -82.5 2.5 -77.5 {name=VDD dir=inout sim_pinname=VDD}
B 5 -162.5 -42.5 -157.5 -37.5 {name=clock_i dir=in sim_pinname=clock_i}
B 5 157.5 -42.5 162.5 -37.5 {name=counter_value_o[0..7] dir=out sim_pinname=counter_value_o}
```

The powered netlist is the reference rather than the unpowered `netlist/nl/<CELL>.nl.v`, because it is the only one of the two that carries `VDD` and `VSS`, and rather than the RTL, because it is elaborated, so a bus is `[7:0]` instead of `[CTR_BW-1:0]`. Pointing the script at parameterised RTL is refused with that reason rather than guessed at. Both netlists come from `make copy-netlist`, so a new macro reaches its first symbol with `make build-top` followed by `make symbol-gl`.

The geometry follows Xschem's own symbol generator (`make_sym.awk`): inputs on the left edge, outputs and any remaining bidirectional ports on the right, 5x5 pin boxes on 20-unit stubs, and pin labels inside the body at text size 0.2. Two house rules are added on top. Supplies leave the body at the top and at the bottom instead of the sides, and the pin pitch is 40, so every pin lands on a multiple of 20 whatever the pin count. Loading a generated symbol into Xschem and saving it again returns it byte for byte, which is the cheapest evidence that it is written the way Xschem writes symbols itself.

The target refuses to overwrite an existing symbol unless `FORCE=1` is given, because the hand work lives in that file and there is no second copy of it.

What the scaffold gets right is the tedious part: the pin set, the directions, the bus ranges and the `sim_pinname` of every pin. What it cannot know is house style. For the counter, that is the whole of the difference between the scaffold and the committed symbol:

| | scaffold | committed `counter_top.sym` |
| --- | --- | --- |
| pin names | `clock_i`, `reset_n_i`, `enable_i`, `counter_value_o[0..7]` | `di_clock`, `di_reset_n`, `di_enable`, `do_b[0..7]` |
| pin order | netlist order, enable before reset | reset before enable |
| body | 280 x 120, pins on a 40 pitch | 160 x 160, pins on a 60 pitch |

Renaming the pins is safe because `sim_pinname` carries the binding to the netlist, which is what the property is for. Rename, arrange, redraw the body, then commit the result and treat it as a source file from then on.

#### Check the Symbol

```sh
make symbol-check-gl                  # check counter_top.sym
make symbol-check-gl CELL=<cellname>  # check the symbol of another cell
```

`symbol-check-gl` compares the committed symbol against the same powered netlist and fails if it no longer describes the macro. It runs as the first step of `generate-xspice`, so every build that produces an XSPICE model has verified the symbol first, and a design that grew a port fails there instead of somewhere downstream.

`sak-pin-reorder.py` already refuses to reorder what it cannot map: it fails on a pin count mismatch, on a `sim_pinname` naming a port the netlist does not have, and on two pins claiming the same port. `symbol-check-gl` adds the case it cannot see and two it has no data for:

- **A pin without `sim_pinname`.** This is the one that matters. A single pin missing the property switches `sak-pin-reorder.py` out of name matching for the whole symbol and into matching by position, which is correct only when the netlist keeps the symbol's port order. Magic sorts the ports of an extracted netlist alphabetically, so it does not. On this macro the fallback happens to abort, because the fixed power map it falls back to expects `a_VPWR` and `a_VGND` while the netlist has `a_VDD` and `a_VSS`. Take that accident away by naming the supplies anything else and the reorder exits 0 having mapped `enable_i` onto `counter_value_o[0]` and `counter_value_o[7]` onto `reset_n_i`. `symbol-check-gl` makes the missing property itself the error, so the outcome no longer depends on what the supplies happen to be called.
- **A direction that disagrees with the netlist.** Nothing downstream reads `dir=`, because a SPICE instance line is positional, so an input drawn as an output survives the whole flow and misleads every reader of the symbol.
- **A port added to the RTL and forgotten in the symbol**, reported against the netlist before any conversion runs rather than as a pin count mismatch in the middle of one.

Every problem names the file, the line and the pin, and the target exits non-zero:

```text
[ERROR] schematic/xschem/counter_top.sym:19: pin 'di_clock' is dir=out, but 'clock_i' is an input port of module 'counter_top'.
[ERROR] schematic/xschem/counter_top.sym: module 'counter_top' has the port 'enable_i', but no pin declares sim_pinname=enable_i. Add the pin to the symbol.
```

The script can also be run by hand on any symbol and netlist pair:

```sh
python3 scripts/verilog2sym.py netlist/pnl/counter_top.pnl.v schematic/xschem/counter_top.sym --check
```

#### RTL Symbol

`schematic/xschem/<CELL>_rtl.sym`, the DUT of the [RTL Xschem Simulation](#rtl-xschem-simulation), has the same two targets:

```sh
make symbol-rtl                    # write schematic/xschem/counter_top_rtl.sym, FORCE=1 overwrites it
make symbol-check-rtl              # check it, runs inside build-rtl-xschem
```

Both compile the RTL with Icarus Verilog, also for `SIM=verilator`, and read the ports from the `.vvp` file, which lists them with their widths in the order of the module header. They work before the first LibreLane run. Yosys is no source for this symbol, as it can return the ports in another order.

This symbol has no `sim_pinname`, because `d_cosim` assigns its nodes to the ports by position. Its pins therefore keep the port names, and `symbol-check-rtl` compares the whole `format` line with the RTL. A port that was added, removed, moved or changed in width fails the check:

```text
[ERROR] schematic/xschem/counter_top_rtl.sym: format does not match the RTL.
        found:    @name [ @@clock_i @@reset_n_i @@enable_i ] [ @@counter_value_o[7..0] ] @symname
        expected: @name [ @@clock_i @@reset_n_i @@enable_i ] [ @@counter_value_o[9..0] ] @symname
```

Arrange the pins of a new scaffold and redraw its body, but do not rename the pins. Both targets refuse a module with `inout` ports, without an input or without an output, and a bus that is not `[N:0]`, which the Verilator model of Ngspice wires to the wrong bits without a message.


### Build Xschem PEX Symbol

Builds the Xschem symbol the PEX flow needs, `schematic/xschem/<CELL>_pex.sym`, from the regular cell symbol `schematic/xschem/<CELL>.sym`:

```sh
make symbol-pex                  # build counter_top_pex.sym from counter_top.sym
make symbol-pex CELL=<cellname>  # build the PEX symbol of another cell
```

The generated symbol is a verbatim copy of `<CELL>.sym` with a single change: `type=subcircuit` becomes `type=primitive`. `counter_top.sym` is already `type=primitive`, because its subcircuit comes from the included XSPICE model and Xschem must not descend into a schematic of that name, so here the copy differs from its source in nothing but the file name. What carries the meaning is the rest, which is inherited:

- **`format="@name @pinlist @symname"`** makes the instance reference `@symname`, which resolves to `<CELL>_pex`, exactly the `.subckt` name the PEX flow writes.
- **The pin order and the `sim_pinname` of every pin** are what `sak-pin-reorder.py` sorts the extracted netlist to, so they have to be the ones of the cell symbol. The symbol names its pins `di_clock`, `do_b[0]` and so on, the layout names them `clock_i`, `counter_value_o[0]`, and `sim_pinname` is what connects the two.

`symbol-pex` runs automatically at the start of `klayout-pex` and `magic-pex`, so the symbol is rebuilt from the current `<CELL>.sym` before every extraction and cannot go stale when a pin is added, removed or renamed. Calling it by hand is only needed to refresh the symbol without re-running an extraction. Anything added to the generated file by hand is lost at the next extraction, so make the change in `<CELL>.sym` instead.

> [!NOTE]
> Every symbol in this project except `counter_top_rtl.sym`, whose `d_cosim` model exists only in Ngspice, also carries `spectre_format="@name ( @pinlist ) @symname"`. Xschem writes that line itself whenever a symbol is built from a schematic's pin list (key `a`, `make_sym.awk`), and it is read **only** by the Spectre netlister, which is also the one that drives VACASK (`xschem.tcl` configures `vacask "$N"` as the default simulator for `netlist_type spectre`). The SPICE netlister used for ngspice ignores it, so it has no effect on any target in this Makefile.
> Do not strip it: without it, instances of the symbol are **silently dropped** from a Spectre/VACASK netlist and the `subckt` line of the symbol itself comes out with an empty port list, with no warning at all.


### Parasitic Extraction (PEX)

Extracts the parasitics of the hardened macro from the final GDS and writes a post-layout SPICE netlist to `netlist/pex/`. It is the transistor-level counterpart of the gate-level XSPICE model, not a replacement for it:

| | `generate-xspice` | `magic-pex` / `klayout-pex` |
| --- | --- | --- |
| input | LibreLane's extracted `netlist/spice/<TOP>.spice` | the final layout `final/gds/<CELL>.gds` |
| standard cells | replaced by XSPICE primitives (`d_lut`, `d_dff`, ...) | flattened to transistors |
| parasitics | none, Liberty delays only | R and C from the layout |
| speed | fast, digital event driven | slow, full analog solve |

The extracted SPICE filenames include the selected extraction mode:
- `klayout-pex` writes `netlist/pex/<CELL>_klayout_pex_<EXT_MODE>.spice`
- `magic-pex` writes `netlist/pex/<CELL>_magic_pex_<EXT_MODE>.spice`

The `EXT_MODE` parameter selects the extraction mode:
- `1` = C-decoupled
- `2` = C-coupled
- `3` = full-RC (default)

**Magic PEX** uses `sak-pex.sh` (installed in the IIC-OSIC-TOOLS container):

```sh
make magic-pex
make magic-pex CELL=counter_top
make magic-pex CELL=counter_top EXT_MODE=1
```

**KLayout PEX** uses `sak-pex.sh -k`, which extracts with the 2.5D engine of `kpex`. Both come with the image from `2026.11` on (kpex 0.10.0):

```sh
make klayout-pex
make klayout-pex CELL=counter_top EXT_MODE=1
```

> [!NOTE]
> For `klayout-pex`, `EXT_MODE=1` (C-decoupled) runs kpex in its mode `C`, which replaces each coupling capacitance by its full value from both nets to the substrate.

Both targets read `final/gds/<CELL>.gds`, so **`make build-top` (or at least `make copy-final`) has to have run first**. They abort with a clear message if the GDS is missing, instead of failing somewhere inside the extractor. Unlike the analog macro there is no Xschem schematic to hand to kpex as the reference netlist, so `klayout-pex` passes the LibreLane-extracted `netlist/spice/<CELL>.spice` instead. LibreLane writes the standard cells there as empty black boxes, which would leave the device check of kpex without devices, so the target first fills in their transistors from the CDL of the PDK (`sg13g2_stdcell.cdl`), in a temporary `netlist/pex/<CELL>_kpex_schematic.spice`.

`klayout-pex` runs `sak-pex.sh -k` as for the analog macros: it keeps MIM and MOM capacitors as devices (`--blackbox y`), reduces the full-RC netlist with TICER (`KPEX_REDUCE`, default `ticer`) and ties the substrate port `sub!` of the 2.5D netlist to `PEX_SUB_NET` (default `VSS`), as Magic ties the substrate to `VSS`, so the netlist keeps the pins of `<CELL>_pex.sym`.

In every `EXT_MODE`, `magic-pex` leaves each parasitic capacitor below `CTHRESH` (`sak-pex.sh -c`, in fF, default `0.01` = 10 aF) out of the netlist. `CTHRESH=0.001` keeps every capacitor Magic can resolve, since it writes smaller ones as `0`, and a larger value gives a smaller netlist, for example `make magic-pex CTHRESH=0.1`.

For full-RC extraction (`EXT_MODE=3`), `magic-pex` additionally exposes the three `extresist` tuning parameters of `sak-pex.sh`. They are ignored in `EXT_MODE=1`/`2`:

| Variable | `sak-pex.sh` option | Default | Meaning |
| --- | --- | --- | --- |
| `THRESHOLD` | `-t` | `10000` mOhm | only nets above this resistance are split into an RC network |
| `MINRES` | `-r` | `1000` mOhm | resistors below this value are merged away |
| `MINDELAY` | `-y` | `1` ps | nets with a smaller RC delay are not split (`0` = gate by resistance only) |

```sh
make magic-pex CELL=counter_top EXT_MODE=3 THRESHOLD=5000 MINRES=500 MINDELAY=2
```

The `.subckt` name in the extracted SPICE file is `<CELL>_pex`: both targets set it via the `sak-pex.sh` option `-n <CELL>_pex`.

Both targets start by running `symbol-pex` (see above), so `schematic/xschem/<CELL>_pex.sym` always reflects the current cell symbol. The `.subckt` pin order in the extracted SPICE file is then reordered with `sak-pin-reorder.py` (installed in the IIC-OSIC-TOOLS container) to match that symbol's pin positions, matching by `sim_pinname` because the symbol and the layout use different pin names. Both targets finish by running [`scripts/check_pex_ports.py`](scripts/check_pex_ports.py), which verifies that every pin of the `.subckt` really reaches the circuit and fails the target otherwise. It is the same check the analog macro runs, see [`macros/inverter/README.md`](../inverter/README.md) for the three cases it catches.

For `counter_top` the full-RC default extracts 4401 transistors into a 630 KB netlist and takes a few seconds. `klayout-pex` is far slower on a digital macro: `counter_top` takes 9 min in `EXT_MODE=2` and 50 min in full-RC.

> [!NOTE]
> Magic's `extresist` step is not deterministic. Two `make magic-pex` runs on the same GDS give the same 4401 transistors, but the R and C counts move by around a percent (across four runs, 2079 to 2095 capacitors and 4609 to 4661 resistors), and the internal node names are renumbered. The committed `netlist/pex/counter_top_magic_pex_3.spice` therefore shows up as modified in `git status` after every run, even when nothing about the layout changed.

To run a **post-layout simulation**, open [`testbenches/xschem/counter_top_tb_tran.sch`](testbenches/xschem/counter_top_tb_tran.sch). It already `.include`s both the XSPICE model and `netlist/pex/counter_top_magic_pex_3.spice`, and above the testbench sit two spare instances, `x2` of `counter_top.sym` and `x3` of `counter_top_pex.sym`, both parked with `spice_ignore=true`. Swap the wired-up `x1` for the one you want. This is the same arrangement the analog testbenches use.

The testbench runs with `.options savecurrents klu method=gear reltol=1e-3 abstol=1e-12 gmin=1e-12 rshunt=1e14`. The looser tolerances and `rshunt` are what the extracted netlist needs. Full-RC extraction splits the nets into fragments, and some of the resulting nodes have no DC path to ground, so with the tighter settings the analog macro uses (`reltol=1e-4 abstol=1e-15 gmin=1e-15`) the post-layout run aborts at the initial timepoint with `Timestep too small; trouble with node ...`. The gate-level XSPICE run does not notice the change, its output is identical either way.

> [!WARNING]
> A post-layout run simulates every transistor of the macro in ngspice. In the IIC-OSIC-TOOLS container, 60 ns of transient take about 80 s, while the full 10 µs gate-level XSPICE run of the same testbench finishes in under 2 s. Use the XSPICE model for functional runs, and the PEX netlist on short, targeted stimuli to check timing and signal integrity.


### Logic Equivalence Check

A gate-level simulation checks the netlist only for the stimuli of its testbench. A logic equivalence check (LEC) proves with a formal solver that the netlist does exactly what the RTL does, for every input sequence. It catches a netlist that no longer matches the RTL, e.g. because the RTL was edited after the last `make build-top`, and any change of function by the flow.

```sh
make lec                         # final/nl/counter_top.nl.v against the RTL
make lec LEC_NETLIST=<netlist>   # another netlist, e.g. the synthesis netlist of a run
make lec-mutant                  # check that lec catches a difference
```

`lec` runs the [EQY](https://github.com/YosysHQ/eqy) script `flow/eqy/counter_top.eqy` in `flow/eqy/work/`. The script reads the netlist as `gate.nl.v` and the Liberty file of the PDK as `stdcell.lib.gz`, two links that `lec` sets next to it, so after a first `make lec` the command `eqy -f -d work counter_top.eqy` in `flow/eqy/` runs it by hand. It lists the RTL files itself, so a file added to `MODULES_SIM` goes into its `read_slang` line too. EQY splits the design into partitions, proves each of them, and exits with 0 only when all of them are equivalent. On the counter, it proves 8 partitions, one per output bit, in a few seconds. Five details of the script matter:

- The RTL is read with the other front end than synthesis: yosys-slang, since `USE_SLANG` is off in `flow/librelane/config.yaml`. With the same front end on both sides, a front end that misreads the RTL would produce the same mistake in the netlist and prove it equivalent. When `USE_SLANG` is turned on, the script has to read the RTL with Yosys' own `read_verilog -sv` instead.
- The functions of the standard cells come from the Liberty file of the PDK, not from its Verilog models. `-ignore_miss_func` skips the cells without a function (e.g. the clock gate `sg13g2_lgcp_1`), and `hierarchy -check` together with `select -assert-none t:sg13g2_*` makes the run fail if the netlist uses a cell without a model, instead of treating it as an empty box that proves trivially.
- EQY pairs the registers of both sides by name and cuts the proof at each pair. The netlist names each flip-flop by its bit (`<register>[0]`) and the RTL keeps the vector, so `splitnets -format []` splits the vectors on the RTL side. The counter would pass without it, since its register drives its output port, but an unpaired register inside a macro leaves a sequential proof between the ports, which PDR may not finish in the `timeout`. An FSM state register pairs only if synthesis keeps its encoding: LibreLane runs Yosys' `fsm` pass, which may re-encode it one-hot under its RTL name, so give each FSM a sized enum (`typedef enum logic [N:0]`) and `(* fsm_encoding = "none" *)` on its state register.
- `clk2fflogic` on both sides makes the clock an input of the proof. Without it, EQY's own SBY script assumes one clock, and a flop on the wrong clock net still proves equivalent.
- Each partition is proved with SBY and the ABC engine `pdr`, which needs no depth bound. A partition that runs into the `timeout` of the script (300 s) counts as not proved, so `lec` fails instead of running on.

`lec-mutant` changes two copies of the netlist: `flow/eqy/mutant_cell.nl.v` has its first `sg13g2_nand2_1` swapped for a `sg13g2_nor2_1`, and `flow/eqy/mutant_clock.nl.v` has its first flop clocked by `enable_i`. It passes only if a partition of `lec` reports `FAIL` on each, so a `lec` that never ran a proof (a missing tool, a broken script) fails it too. Run it after changing the script, to make sure the check can still fail.

`lec` has limits:

- It checks function, not timing. Static timing analysis and gate-level simulation stay.
- A register the RTL leaves unknown (`X`) matches any netlist, because EQY takes an `X` in the RTL as don't-care. Deleting the reset from the RTL of the counter still passes against the old netlist.
- It pairs registers by name, so it can fail on a correct netlist or run into the time limit. `sg13g2_dfrbpq_1` only resets to 0, so synthesis stores a register that resets to 1 inverted, and the match by name then compares the complement. A Gray counter with a binary register next to its Gray output fails, and some of its partitions also run into the limit. Such a macro needs extra match rules in its script. Variants of the counter with an asynchronous reset, a pipeline stage, a small FSM or only a Gray register pass without any.

LibreLane has an equivalence step of its own (`Yosys.EQY`, enabled with `RUN_EQY`), but it skips every PDK other than sky130A, which is why the macro runs EQY from its Makefile. `lec` was tested with IIC-OSIC-TOOLS `2026.12`.


### Via Redundancy and Current Density

The same checks as in the analog macros, see [Via Redundancy and Current Density](../../README.md#via-redundancy-and-current-density) in the top-level README. `make check-via-redundancy` reports the single cuts whose failure opens a net of the final GDS. The standard cells are black boxes, since their contacts are the library's, so the report covers the routing of LibreLane, which joins signal wires with single vias. `make current-view` runs `sim-gl-power-cocotb` with the fast library at 1.65 V (`CURRENT_LIBS`, report `verification/sim_gl_power_cocotb_fast.rpt`), the worst case of the current limits, and writes `final/current/counter_top.yaml` from the total power divided by 1.65 V, as the current into `VDD` and out of `VSS`. `make check-current-density` checks the final GDS from that view:

```sh
make check-via-redundancy
make current-view
make check-current-density
```


### Lint, Build, Verify and Simulate All

Lints, builds, verifies and simulates the whole macro:

- `lint-verilog-all`
- `build-fpga`
- `build-top`
- `lec`
- `lec-mutant`
- `magic-pex`
- `sim-all`
- `check-via-redundancy`
- `current-view`
- `check-current-density`

Linting runs first to fail fast on structural RTL issues. `lec` proves the netlist of this build equivalent to the RTL, and `lec-mutant` checks that this proof can fail. The simulations run **after** the build, so the gate-level simulations (`sim-gl-cocotb`, `sim-gl-sdf-cocotb`, `sim-gl-power-cocotb`, `sim-gl-xschem`) run on the netlists and the XSPICE model produced by this build, not on those of a previous one. `magic-pex` sits between the two, so the post-layout netlist the Xschem testbench includes is extracted from the GDS of this build as well. `klayout-pex` is commented out in the recipe: it works (see [Parasitic Extraction (PEX)](#parasitic-extraction-pex)), but it is a second full extraction that nothing in the flow consumes. The DRC and LVS verification is done within the LibreLane flow.

```sh
make all
```


### Generate XSPICE File

To generate an XSPICE file of the macro for mixed-signal simulation in Xschem, run:

```sh
make generate-xspice
```

This builds the XSPICE model **directly from the LibreLane-extracted SPICE netlist** in `netlist/spice/<TOP>.spice` (copied from the last run by `make copy-netlist`). Three steps do the work:

1. `symbol-check-gl` verifies that `schematic/xschem/<TOP>.sym` still describes the ports of the macro, see [Check the Symbol](#check-the-symbol). It runs first so that a symbol which no longer matches the design fails the target before anything is converted.
2. `spi2xspice.py` replaces every standard cell with an XSPICE primitive (`d_lut`, `d_dff`, …), taking the pin order from the inline black-box `.subckt` stubs in the extracted netlist and the logic functions from the Liberty file.
3. `sak-pin-reorder.py` (installed in the IIC-OSIC-TOOLS container) reorders the resulting `.subckt` ports to match the Xschem symbol in `schematic/xschem/<TOP>.sym`.

> [!NOTE]
> This target runs automatically as part of `make build-top` (right after `copy-netlist`), so the XSPICE model always matches the netlists of the current LibreLane run. The simulation timing parameters (`-io_time`, `-time`, `-idelay`, `-odelay`, `-cload`) are pinned in the Makefile, so regeneration is deterministic.
> Conversion pipeline: check the Xschem symbol → extracted SPICE (`.spice`) → XSPICE (`.xspice`) → reorder pins according to the Xschem symbol.

#### What You Must Consider

To get a working gate-level Xschem simulation from a LibreLane-generated netlist, two things must line up:

**1. Power nets must not collide with the testbench `.GLOBAL` nets.**
The extracted netlist names its supplies `VDD`/`VSS`, and the Xschem testbench declares `.GLOBAL VDD`. If the digital block exposed a node literally named `VDD`, ngspice would merge it with the analog global supply and abort with `singular matrix: check node auto_dac...`. `spi2xspice.py` avoids this by bridging every power (and otherwise unused) boundary net to a private `dig_<net>` node. Nothing is required from you here, but keep it in mind if you adapt the script or rename supplies.

**2. Symbol pins must declare their netlist name via `sim_pinname`.**
Magic sorts the top-level ports alphabetically, so their order in the extracted netlist does **not** match the symbol. `sak-pin-reorder.py` therefore maps pins **by name**: every pin in `schematic/xschem/<TOP>.sym` must carry a `sim_pinname=<netlist_name>` property, where the name is the RTL/netlist signal name, e.g.

```
B 5 ... {name=di_clock   dir=in    sim_pinname=clock_i}
B 5 ... {name=do_b[0..7] dir=out   sim_pinname=counter_value_o}
B 5 ... {name=VDD        dir=inout sim_pinname=VDD}
```

The script derives the XSPICE pin from that name (`clock_i` → `a_clock_i`, `counter_value_o[0]` → `a_counter_value_o_0_`) and matches by it, independent of port order. A bus `sim_pinname` may be given as a bare base (`counter_value_o`). The symbol bus indices are applied to it.

> [!NOTE]
> When you add a port to the design, add the matching pin to the symbol **and** give it a `sim_pinname` equal to the netlist signal name. `make symbol-check-gl` verifies both on every build, and `sak-pin-reorder.py` aborts with a clear `expects XSPICE pin ... which is not in the .subckt` error for anything that reaches it.
> If any pin lacks `sim_pinname`, `sak-pin-reorder.py` falls back to positional matching (power by a fixed name-map, signals by position), which is only correct when the netlist keeps the symbol's port order (e.g. a Yosys `.nl.v` fed through `vlog2Verilog`). The Magic-extracted netlist used here never does, so `symbol-check-gl` rejects a pin without `sim_pinname` outright rather than leaving the outcome to that fallback.

Then run the gate-level simulation as usual (see [Gate-Level Xschem Simulation](#gate-level-xschem-simulation)):

```sh
make sim-gl-xschem
```


### Clean

`make clean` deletes all generated files and folders. The sources stay untouched: the RTL, the schematics, symbols and testbenches, the scripts, the LibreLane and FPGA configurations, and `render/blender/`. Deleted are:

- `flow/librelane/runs/` and `flow/final/` (LibreLane run directories and the saved views)
- `final/` (GDS, LEF, Liberty, NL, PNL, SPEF and Verilog header deliverables)
- `netlist/` (NL, PNL, SPICE, XSPICE and the extracted PEX netlists)
- `render/img/` (the layout renders and the drawings of the RTL and of the gate-level netlist)
- `verification/` (the reports copied from the last LibreLane run)
- `schematic/xschem/simulations/`, `testbenches/xschem/simulations/` and the `plot_simulations/` outputs (`data/`, `figures/`, `__pycache__/`)
- `testbenches/cocotb/sim_build/`, the Icarus Verilog waveforms in `testbenches/verilog/`, and the `__pycache__` folders under `scripts/` and `testbenches/cocotb/`
- the FPGA outputs of every board (`fpga/<board>/build/`), by calling `make clean` in [`fpga/`](fpga/)

Every target recreates the folders it writes to, so a clean rebuild is:

```sh
make clean
make all
make render-rtl       # not part of make all
make render-netlist   # not part of make all
```

> [!WARNING]
> Most of these outputs are committed in this repository, so `make clean` leaves a large deletion set in `git status`. Run `git restore .` to get the tracked ones back if you did not mean to remove them. The LibreLane run directories under `flow/librelane/runs/` are **not** tracked and cannot be restored that way.

> [!NOTE]
> The Xschem testbench `.include`s both the XSPICE model `netlist/xspice/counter_top.xspice` and the extracted netlist `netlist/pex/counter_top_magic_pex_3.spice`, and the gate-level cocotb run needs the netlists in `netlist/`. Directly after `make clean`, run `make build-top` **and** `make magic-pex` (or the full `make all`, which does both) once before `make sim-gl-xschem` or `make sim-gl-cocotb`, otherwise the includes fail.


## Standard Cell Libraries

The `ihp-sg13g2` PDK in the IIC-OSIC-TOOLS container ships three standard cell libraries, and this macro hardens on the first one: the IHP low-voltage library `sg13g2_stdcell` (IHP LV), the IHP high-voltage library `sg13g2_stdcell_hv` (IHP HV), and version 1.1 of [`ez130_8t`](https://iip.ethz.ch/ez-library/ihp130-8t.html) (ETH LV), an [open library from ETH Zurich](https://arxiv.org/abs/2609.29965) on the same thin-oxide transistors as IHP LV, available since image tag `2026.10`. The following numbers are read from the library views.

| | IHP LV | IHP HV | ETH LV |
|---|---|---|---|
| Library | `sg13g2_stdcell` | `sg13g2_stdcell_hv` | `ez130_8t` |
| Row height | 3.78 µm | 7.14 µm | 3.36 µm |
| Tracks per row at 0.42 µm pitch | 9 | 17 | 8 |
| Site width | 0.48 µm | 0.48 µm | 0.42 µm |
| Transistors | `sg13_lv_*` | `sg13_hv_*` | `sg13_lv_*` |
| Liberty corners | 1.08 V to 1.65 V (6) | 3.0 V to 3.6 V (3) | 1.08 V to 1.32 V (3) |
| Cells in Liberty / LEF | 84 / 84 | 84 / 84 | 214 / 220 |
| Combinational functions | 28 | 28 | 61 |
| Buffer drive strengths | 5 | 5 | 13 |
| Inverter (`inv_1`, `INVX3`) | 5.44 µm² | 13.71 µm² | 4.23 µm² |
| Flip-flop with asynchronous reset (`dfrbpq_1`, `DFFRQX3`) | 48.99 µm² | 147.37 µm² | 28.22 µm² |
| Flip-flop without reset (`DFFQX1`) | none | none | 22.58 µm² |
| Well and substrate ties | in every cell | in every cell | separate `WELLTAP` cell |
| Dynamic power data in Liberty | yes | no | yes |
| Views besides Liberty, LEF, GDS, Verilog, CDL | SPICE, Xschem, VACASK | SPICE, Xschem | none |
| LibreLane configuration in the PDK | yes | yes | no |

So IHP LV is a 9-track library and ETH LV an 8-track library. IHP HV is neither: its thick-oxide cells need 17 tracks. Rows of different height do not abut, so the library is a choice per macro.

Every combinational function of IHP LV also exists in ETH LV, and ETH LV adds 33 more. IHP HV has the same cell set as IHP LV. ETH LV additionally has:

- **Arithmetic:** the full adder `FAX1`, the half adder `HAX2`, the minority gate `MIN3X*`, and the three-input `XOR3X*` and `XNOR3X*`.
- **Multiplexer:** the inverting `MUXI2X*`.
- **Complex gates:** `AO211`, `AO22`, `AO31`, `AOI211`, `AOI31`, `OA21`, `OA211`, `OAI22`, `OAI211`, `OAI221`, `OAI31`, `AOAI211` and `OAOI211`.
- **Gates with inverted inputs:** `AND3B`, `OR3B`, `NAND4B`, `NAND4BB`, `NOR3B`, `NOR4B`, `NOR4BB`, `AOI21B`, `AOI2B1`, `AOI2B2`, `AOI2B2B`, `AOI2BB2`, `OAI2BB2` and `OAI2B2B`.
- **Sequential cells:** the flip-flop without reset `DFFQX*`, the flip-flop banks `DFFRQ2X*` (2 bits) and `DFFRQ4X*` (4 bits, double height) with a shared clock and reset, which the open flow does not infer, and the active-low latch without reset `LATNQX*`.
- **Physical cells:** `WELLTAP`, `FILLER16`, `DECAP16`, `DECAP32`, and the antenna diodes `ANTENNA2`, `ANTENNA4` and `ANTENNA8`.

IHP LV keeps a few cells that ETH LV lacks: the bus keeper `sg13g2_sighold`, the scan flip-flop with set and reset `sg13g2_sdfbbp_1`, and three delay gates against the single `DLY1X2`.

The drive digit is not comparable between the libraries. `BUFX3` has the `max_capacitance` of `sg13g2_buf_1` (0.3 pF), `BUFX12` that of `sg13g2_buf_4` and `BUFX48` that of `sg13g2_buf_16`. A cell with the same drive is smaller by the ratio of the sites, (0.42 × 3.36) / (0.48 × 3.78) = 0.78, and the flip-flops shrink more than that. `INVX1`, `INVX2` and `INVX3` even share one footprint and differ only in transistor width, so a higher digit costs no area but more input capacitance.

### Switching the Library

The library is selected in [`flow/librelane/config.yaml`](flow/librelane/config.yaml). `STD_CELL_LIBRARY` alone is not enough, because the configuration also names the Liberty files and the corners of IHP LV. For IHP HV, replace the block from `# Define Standard Cells` to `DEFAULT_CORNER` with the following lines. The PDK configuration of the library supplies the rest.

<details>
<summary>Show Configuration for IHP HV</summary>

```yaml
# Define Standard Cells
STD_CELL_LIBRARY: sg13g2_stdcell_hv

# Technology LIBs
LIB:
  "*_fast_3p60V_m40C":
    - pdk_dir::libs.ref/sg13g2_stdcell_hv/lib/sg13g2_stdcell_hv_fast_3p60V_m40C.lib.gz

  "*_slow_3p00V_125C":
    - pdk_dir::libs.ref/sg13g2_stdcell_hv/lib/sg13g2_stdcell_hv_slow_3p00V_125C.lib.gz

  "*_typ_3p30V_25C":
    - pdk_dir::libs.ref/sg13g2_stdcell_hv/lib/sg13g2_stdcell_hv_typ_3p30V_25C.lib.gz

# Corners
STA_CORNERS:
  - nom_fast_3p60V_m40C
  - nom_slow_3p00V_125C
  - nom_typ_3p30V_25C

DEFAULT_CORNER: nom_typ_3p30V_25C
```

</details>

ETH LV takes more. The image ships its views but no LibreLane configuration, so `STD_CELL_LIBRARY: ez130_8t` stops right away with `Neither '.../libs.tech/librelane/ez130_8t/config.tcl' nor ... were found`. Keep the name of the default library instead and replace everything it implies. Replace the same block with the first of the following two listings, and save the second one as `flow/librelane/tracks_ez130.info`.

<details>
<summary>Show Configuration for ETH LV</summary>

```yaml
# Define Standard Cells
# The name stays at the PDK default, every view it implies is replaced below
STD_CELL_LIBRARY: sg13g2_stdcell

# Views
TECH_LEFS:
  "*": pdk_dir::libs.ref/ez130_8t/lef/ez130_sg13g2_tech.lef
CELL_LEFS: [pdk_dir::libs.ref/ez130_8t/lef/ez130_8t.lef]
CELL_GDS: [pdk_dir::libs.ref/ez130_8t/gds/ez130_8t.gds]
CELL_VERILOG_MODELS: [pdk_dir::libs.ref/ez130_8t/verilog/ez130_8t.v]
CELL_SPICE_MODELS: [pdk_dir::libs.ref/ez130_8t/cdl/ez130_8t.cdl]
CELL_CDLS: [pdk_dir::libs.ref/ez130_8t/cdl/ez130_8t.cdl]
FP_TRACKS_INFO: dir::tracks_ez130.info

# Well and substrate ties
WELLTAP_CELL: WELLTAP
FP_TAPCELL_DIST: 20

# Role cells, matched to the IHP LV defaults on max_capacitance
SYNTH_DRIVING_CELL: BUFX12/Y
SYNTH_CLK_DRIVING_CELL: BUFX12/Y
SYNTH_BUFFER_CELL: BUFX3/A/Y
SYNTH_TIEHI_CELL: TIEHI/Y
SYNTH_TIELO_CELL: TIELO/Y
FILL_CELLS: [FILLER1, FILLER2, FILLER4, FILLER8, FILLER16]
DECAP_CELLS: [DECAP4, DECAP8, DECAP16, DECAP32]
CELL_PAD_EXCLUDE: ["FILLER*", "DECAP*"]
TRISTATE_CELLS: ["TBUFX*", "TINVX*"]
DIODE_CELL: ANTENNA2/A
PDN_RAIL_WIDTH: 0.32
CTS_ROOT_BUFFER: BUFX48
CTS_CLK_BUFFERS: [BUFX24, BUFX12, BUFX6]

# Technology LIBs
LIB:
  "*_fast_1p32V_m40C":
    - pdk_dir::libs.ref/ez130_8t/lib/ez130_8t_ff_1p32v_m40c.lib.gz

  "*_slow_1p08V_125C":
    - pdk_dir::libs.ref/ez130_8t/lib/ez130_8t_ss_1p08v_125c.lib.gz

  "*_typ_1p20V_25C":
    - pdk_dir::libs.ref/ez130_8t/lib/ez130_8t_tt_1p20v_25c.lib.gz

# Corners
STA_CORNERS:
  - nom_fast_1p32V_m40C
  - nom_slow_1p08V_125C
  - nom_typ_1p20V_25C

DEFAULT_CORNER: nom_typ_1p20V_25C
```

</details>

<details>
<summary>Show Track File for ETH LV</summary>

```text
Metal1 X 0.21 0.42
Metal1 Y 0.0 0.42
Metal2 X 0.21 0.42
Metal2 Y 0.0 0.42
Metal3 X 0.21 0.42
Metal3 Y 0.0 0.42
Metal4 X 0.21 0.42
Metal4 Y 0.0 0.42
Metal5 X 0.21 0.42
Metal5 Y 0.0 0.42
TopMetal1 X 0.0 3.36
TopMetal1 Y 0.0 3.36
TopMetal2 X 0.0 4.0
TopMetal2 Y 0.0 4.0
```

</details>

- `TECH_LEFS`: `ez130_8t` has its own technology LEF with a 0.42 µm vertical routing pitch and the site of 0.42 µm × 3.36 µm. The stock `sg13g2_tech.lef` does not fit the cells.
- `FP_TRACKS_INFO`: the file follows that LEF. With the tracks of the PDK, detailed routing still reports 0 errors, but on the counter Magic then flags 41 and KLayout 5 `M1.b` errors.
- `WELLTAP_CELL`: the cells carry no well and substrate ties. Without tap cells, routing, LVS, antenna and timing stay clean, and only DRC fails: 3914 `LU.a` and `LU.b` errors in Magic and 49 `LU.b` errors in KLayout. With taps every 20 µm the counter gets 103 tap cells (436 µm²).
- `CELL_SPICE_MODELS`: the library ships no SPICE view, so the CDL also serves LVS.
- Role cells: the digit is matched on `max_capacitance`, as explained above. A smaller clock buffer is worth trying.
- Not in the block, since the counter does not need them: `SYNTH_LATCH_MAP` and `SYNTH_TRISTATE_MAP` still name IHP LV cells, so a design with latches or tri-states needs its own maps. `SYNTH_EXCLUDED_CELL_FILE` and `PNR_EXCLUDED_CELL_FILE` still list IHP LV cells, which is harmless apart from the `[STA-0122] cell 'sg13g2_lgcp_1' not found` warnings, but they leave the clock gates and the scan flip-flop of ETH LV selectable.

### What Works After the Switch

`make librelane` runs through on all three libraries with 0 DRC, LVS and antenna errors and timing met. The targets after LibreLane are still written for IHP LV:

| Target | IHP HV | ETH LV |
|---|---|---|
| `make librelane`, `librelane-nodrc` | works | works |
| `make copy-final`, `copy-netlist`, `copy-render`, `render-gds`, `magic-pex` | works | works |
| `make copy-reports`, and with it `make build-top` | stops, it names the six IHP LV corners | stops for the same reason |
| `make generate-xspice` | exits 0 with an empty model, because the recipe names the IHP LV Liberty. With the HV Liberty in the recipe and 3.3 V in the testbench, `make sim-gl-xschem` counts | exits 0 with an empty model, and `spi2xspice.py` cannot read the ETH Liberty yet |
| `make sim-gl-cocotb` | passes with `SCL=sg13g2_stdcell_hv` | fails with `SCL=ez130_8t`: the library has no `sg13g2_udp.v` and no Verilog models for `WELLTAP` and `FILLER*`. It passes after dropping that source and adding empty modules |
| `make sim-gl-sdf-cocotb` | stops, because `SDF_CORNER` names a corner of IHP LV | stops for the same reason |

> [!WARNING]
> `make copy-reports` stops at the first corner the library lacks, after it has removed the reports of the earlier run, and `make copy-final` and `make copy-netlist` overwrite committed files. Restore them with `git restore .` in this folder after trying another library.

> [!IMPORTANT]
> <details>
> <summary>Show Consequences at the Chip Top-Level</summary>
>
> The library of a macro also has consequences at the chip top-level. The template chip runs its core at 1.5 V ([`doc/specifications.md`](../../doc/specifications.md)), which is outside the 1.08 V to 1.32 V of ETH LV, so a chip with an ETH LV macro has to run its core at 1.2 V. A test run of the chip with the ETH LV counter routes with 0 errors and LVS matches, where LVS at the chip top-level compares the macro by its pins and its interior is checked in its own LibreLane run. It takes two changes in the top-level [`config.yaml`](../../flow/librelane/config.yaml): remove the three corners above 1.32 V from `STA_CORNERS` and from the `lib` list of `counter_top`, and set `DEFAULT_CORNER: nom_typ_1p20V_25C`. It also needs `STA_MACRO_PRIORITIZE_NL: false`, which the chip sets already and which makes STA read the timing model in `final/lib/` of the macro and not its netlist. Without that line STA finds no Liberty for the ETH LV cells and turns them into black boxes, so all paths through the counter disappear, and only the `Creating black box` lines in `sta.log` give it away. With it, the worst setup slack through a counter is +10.43 ns against +10.50 ns with IHP LV in the same mode, while the worst path of the chip starts at the SRAM and reads +2.30 ns with both. The hold slack from `rst_n_PAD` into `counter2` drops to +0.11 ns against +0.36 ns in the fast corner at 1.32 V. The full-chip DRC was not part of that test. An IHP HV macro needs a 3.3 V domain and level shifters towards the core, which the template chip does not have.
>
> </details>

### Measured Results

Same RTL, 200 µm × 100 µm die, `SYNTH_STRATEGY: DELAY 4` and the configurations above in image tag `2026.10`, with the typical corner at 1.2 V for IHP LV and ETH LV and at 3.3 V for IHP HV.

| | IHP LV | IHP HV | ETH LV |
|---|---|---|---|
| Synthesised cell area (`stat.rpt`) | 742 µm² | 2293 µm² | 401 µm² |
| Standard cell area after place and route | 1285 µm² | 2910 µm² | 1184 µm², 748 µm² without tap cells |
| Core area and rows | 12802 µm², 18 | 8061 µm², 6 | 13395 µm², 21 |
| Utilisation | 10.0 % | 36.1 % | 8.8 % |
| Flip-flops | `sg13g2_dfrbpq_1` + `sg13g2_tiehi` | `sg13g2_hv_dfrbpq_1` + `sg13g2_hv_tiehi` | `DFFQX1` |
| Worst setup slack at 20 ns | 13.44 ns | 13.75 ns | 14.50 ns |
| Shortest period that closes | 1.6 ns | 3.0 ns | 1.7 ns |
| Total power in `power.rpt`, 50 MHz | 52.6 µW | leakage only | 46.0 µW |
| Supply power at transistor level, 50 MHz | 57.2 µW | 779 µW | 55.7 µW |
| Static power at transistor level | 0.74 µW | 0.0036 µW | 1.70 µW |

The shortest period comes from a sweep of `CLOCK_PERIOD` with `make librelane-nodrc`. The transistor-level values come from `make magic-pex EXT_MODE=2` and an ngspice run with the nominal supply, 6 fF on each output and a 50 MHz clock, averaged over 16 counting cycles.

ETH LV nearly halves the synthesised area, mostly because of the flip-flop without reset: IHP LV spends 56 µm² per bit on a flip-flop with an unused asynchronous reset plus its tie cell, ETH LV 23 µm². After place and route the gap narrows: timing repair adds hold buffers (20 `sg13g2_dlygate4sd3_1` with 327 µm² in IHP LV, 29 `BUFX3` with 164 µm² in ETH LV), and the tap cells of ETH LV follow the core and not the logic, which costs 436 µm² on this large, nearly empty die. IHP HV costs three times the area of IHP LV but needs no hold buffers. Since `impl.sdc` puts only the 0.1 ns of `signoff.sdc` on hold, IHP LV gets 18 of these hold buffers, and 1246 µm² after place and route against 1279 µm² with the setup value on hold, both in image tag `2026.12`, where the table is from `2026.10`. ETH LV and IHP HV were not measured again.

In speed, the two thin-oxide libraries are close. At 20 ns the worst path starts at `enable_i` and runs through the hold buffers, so that slack says little about the library. The shortest period compares register-to-register paths, where IHP LV is slightly ahead. IHP HV closes at about 1.9 times that period.

The power numbers come with three caveats. First, on this nearly empty die the leakage is almost entirely decap fill (97 % in IHP LV and 99 % in ETH LV), which leaks more per area in ETH LV, while the logic of ETH LV alone leaks 12 nW against 22 nW in IHP LV. Second, the clock buffers decide more than the library: with `sg13g2_buf_4` and `BUFX12` as root buffer, the supply power drops to 37.2 µW for IHP LV and 29.4 µW for ETH LV, and the advantage of ETH LV grows from 2.5 % to 21 %. Third, the `power.rpt` numbers are vectorless estimates: they sit below the transistor-level values, more for ETH LV than for IHP LV, and for IHP HV the dynamic part is missing altogether. At 3.3 V, the supply power of IHP HV is 13.6 times that of IHP LV.


## Start a New Digital Macro from This Template

The counter is meant to be the starting point for a new digital macro. It already carries the full digital flow: SystemVerilog RTL, Verilator lint, Icarus Verilog and cocotb simulation, the LibreLane hardening flow with its SDC files and pin order, the XSPICE model generation for mixed-signal simulation in Xschem, and an FPGA emulation flow for three boards. `make macro FROM=counter NAME=<name>` in [`macros/`](../) copies and renames it, including `TOP` in every `fpga/<board>/Makefile` and `DESIGN_NAME` in the LibreLane config. See [Start a New Macro from an Existing One](../README.md#start-a-new-macro-from-an-existing-one) for what the target does, what is left to do afterwards, and where to register the macro at the chip top-level.
