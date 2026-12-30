# Macros

Every folder here is one macro with its own `Makefile` and `README.md`, following the same conventions as the chip top-level (`make help`, `make all`, `make clean`). The chip builds them through `make build-<macro>` and cleans them through `make clean-all` in the top-level [`Makefile`](../Makefile). The two shipped macros are the two archetypes a new block starts from:

| Macro | Kind | Source of truth | Flow |
| --- | --- | --- | --- |
| [`counter/`](counter/) | digital | SystemVerilog in `rtl/` | Verilator lint, Icarus Verilog and cocotb simulation, LibreLane hardening with DRC and LVS inside the run, XSPICE model for the mixed-signal Xschem simulation, FPGA emulation on three boards |
| [`inverter/`](inverter/) | analog | Xschem schematic and hand-drawn GDS in `layout/`, which the KLayout scripts in `scripts/layout/` reproduce | Four Xschem testbenches, KLayout DRC, LVS and PEX, gdscheck DRC, Magic LVS and PEX, LEF, Liberty and Verilog stub export by Magic, CACE characterization, Chipify corner and mismatch sweeps |

The `Makefile` in this folder has one job: it starts a new macro as a renamed copy of an existing one.


## Directory Structure

```text
📁 macros/
├─ 📁 counter/                digital macro, see counter/README.md
├─ 📁 inverter/               analog macro, see inverter/README.md
├─ 📁 scripts/
│  └─ rename_gds_cells.py     renames the cells inside a GDS, used by make macro
├─ Makefile
└─ README.md
```


## Makefile Targets

### Show Available Targets

```sh
make help
```


### PDK Guard

`make macro` needs the `ihp-sg13g2` PDK, only `help` is exempt. The target renames the cells inside the copied GDS with KLayout and produces a macro that the chip flow builds against `ihp-sg13g2`, so a wrong `$PDK` is caught before it starts:

```sh
$ make macro FROM=inverter NAME=amplifier
Makefile:18: *** PDK is "ihp-sg13cmos5l", but the macros need "ihp-sg13g2". Run `sak-pdk ihp-sg13g2` in this shell and retry, or pass REQUIRED_PDK= to skip this check.  Stop.
```

The check is a parse-time conditional at the top of the Makefile, the same one every macro and IP Makefile carries. Switch the PDK with `sak-pdk ihp-sg13g2`, or pass `REQUIRED_PDK=` to skip the check.


### Start a New Macro from an Existing One

```sh
make macro FROM=<macro> NAME=<name>
```

`FROM` is the macro to copy, `inverter` for an analog block, `counter` for a digital one, or any macro of your own that is already here. `NAME` is the name of the new macro: a lowercase letter followed by lowercase letters, digits or underscores, so that it works as a file name, a GDS cell name and a Verilog module name alike. The top cell follows the convention of the copied macro, so `NAME=amp` gives the cells `amp` and `amp_top` from the inverter, and `NAME=fifo` gives the module `fifo_top` from the counter.

The target refuses to run when `NAME` exists already. Otherwise it does, in this order:

1. Copies every file of `FROM` that git knows about, tracked or untracked but not ignored. LibreLane runs, `sim_build/`, `__pycache__/` and the other ignored build outputs stay behind. A tracked file missing from the working tree, for example after `make clean` in `FROM`, is skipped. Outside a git checkout it falls back to copying the whole folder.
2. Runs `make clean` in the copy, so that the committed build outputs of the copied macro (`final/`, `netlist/`, `render/img/`, the reports) are gone as well.
3. Renames every file and folder whose name carries `FROM`.
4. Replaces `FROM` inside every text file, in its three spellings `inverter`, `Inverter` and `INVERTER`. That covers `TOP` in the `Makefile` and in every `fpga/<board>/Makefile`, `DESIGN_NAME` and `VERILOG_FILES` in `flow/librelane/config.yaml`, the symbol instances and the `.include` lines in the Xschem testbenches, `name:`, `template:` and `script:` in the CACE yaml, the symbol instances in the Chipify templates and the template names in the Chipify datasheets, the file names in the plot scripts, the module names and include guards in the RTL, and `lib_name` and `lib_path` in the `.klib` library map. The Surfer wave views (`.surf.ron`) then get back their field `display_item_ref_counter`, without which Surfer refuses to load a view.
5. Renames the cells inside every GDS in `layout/` with [`scripts/rename_gds_cells.py`](scripts/rename_gds_cells.py). The DRC, LVS and PEX targets pass the file name as the cell name, so the two must match. A `.klay.gds` references cells from the libraries that its `.klay.klib` maps to other GDS files, and each link is stored inside the GDS by library name and cell name, where no text edit reaches it. The script processes the files in dependency order, libraries before the layouts that use them, and relinks every reference to the renamed cell of the renamed library, which is what KLayout resolves through its Library Manager plugin when you open the layout afterwards. It runs without the PDK, so the PCells stay frozen exactly as the source saved them instead of being re-evaluated against the installed PDK. The geometry does not change, an XOR of every layer against the source with the library maps resolved is empty.
6. Lists what still carries the old name. Markdown files and notebooks are left alone on purpose, they describe the copied design rather than reference it, and a blind rename would turn their prose into nonsense. The check skips the Surfer wave views, which keep the field of step 4. Anything else in that list is something the target could not know about.

The copy is a complete macro that builds as one: `make all` in the new folder passes exactly as it does in the source, because nothing but names has changed. So the copy is the moment to commit, before the real work starts.

Run `make all` in the copy before any single simulation target. Step 2 removed the generated netlists, and the testbenches include them: `netlist/pex/<NAME>_magic_pex_3.spice` and `netlist/pex/<NAME>_top_magic_pex_3.spice` in the analog testbenches, `netlist/xspice/<NAME>_top.xspice` and `final/nl/` in the gate-level simulations of the digital ones.

For a new analog macro named `amp` and a new digital macro named `fifo`:

```sh
cd macros
make macro FROM=inverter NAME=amp
make macro FROM=counter NAME=fifo
```

> [!NOTE]
> The target runs in the IIC-OSIC-TOOLS container: it needs GNU `find`, `grep`, `sed` and `xargs`, and `klayout` for the GDS step.


### What Is Left to Do

The new macro still implements the copied design under its new name. What follows is the work the target cannot do.

#### From the Inverter (Analog)

1. Replace the design: the schematics and symbols in `schematic/xschem/`, the layout sources `layout/<NAME>.gds` and `layout/<NAME>_top.klay.gds`, the export `layout/<NAME>_top.gds`, and the layout scripts `scripts/layout/<NAME>.py` and `scripts/layout/<NAME>_top.py` that write them, see [Layout Sources and the Exported Tapeout GDS](inverter/README.md#layout-sources-and-the-exported-tapeout-gds) and [Generate the Layout with KLayout Python Scripts](inverter/README.md#generate-the-layout-with-klayout-python-scripts). A new layout drawn by hand needs `LAYOUT_SOURCE ?= manual` at the top of the `Makefile`, or `make all` writes the inverter again from the copied scripts. Keep the box on the `prBoundary` layer (`189/0`) around the top cell and resize it with the macro, `make check-boundary` verifies it. List the pins of the new layout in the `lef` target of the `Makefile`, which sets their LEF directions.
2. Rewrite the testbenches in `testbenches/xschem/` and the plot scripts in `testbenches/xschem/plot_simulations/` for the new pins and measurements. `make symbol-pex` rebuilds `<CELL>_pex.sym` from the cell symbol, so only the cell symbol needs drawing.
3. Adapt the CACE datasheet `verification/cace/<NAME>.yaml` with its template and script, or delete the CACE folder together with the `sim-cace` line of `sim-all`. Adapt the Chipify templates in `verification/chipify/templates/` to the new testbenches and the datasheets in `verification/chipify/datasheets/` to their measurements and limits, or delete the Chipify folder together with the `sim-chipify` line of `sim-all`.
4. Adapt the current-view testbench `testbenches/xschem/<NAME>_top_tb_current.sch` to the worst operating state of the new design, and let it write a `<pin> <ampere>` line for every pin that carries a DC current, so that `make current-view` writes `final/current/<NAME>_top.yaml`.
5. The sizing notebook `scripts/sizing/sizing_<NAME>.ipynb` and the figures next to it are specific to the inverter, adapt or delete them.
6. Rewrite `README.md` and `render/blender/README.md`.

#### From the Counter (Digital)

1. Replace the RTL in `rtl/` and adjust `MODULES_SYNTH` and `MODULES_SIM` in the `Makefile` and the `read_slang` line of the EQY script `flow/eqy/<NAME>_top.eqy` when you add or drop files. `rtl/constants.sv` keeps its name, its macros were renamed with the rest. Give each FSM a sized enum and `(* fsm_encoding = "none" *)` on its state register, so that `make lec` can pair it with the netlist, see [Logic Equivalence Check](counter/README.md#logic-equivalence-check).
2. When the ports change, delete the three symbols in `schematic/xschem/` instead of editing them. An edited copy of a counter symbol looks plausible, but `make symbol-check-rtl` and `make symbol-check-gl` reject every pin that no longer matches a port. Scaffold the RTL symbol first, it needs no hardening. Then harden once, scaffold the gate-level symbol from the ports of the hardened design, arrange it, and only then run the full flow:

    ```sh
    make symbol-rtl       # scaffold schematic/xschem/<TOP>_rtl.sym from the RTL, keep its pin names
    make librelane        # harden the new design
    make copy-netlist     # brings netlist/pnl/<TOP>.pnl.v into the tree
    make symbol-gl        # scaffold schematic/xschem/<TOP>.sym from its ports
    xschem schematic/xschem/<TOP>.sym   # rename pins to house style, arrange, draw the body
    make all
    ```

    The RTL symbol has to exist before `build-rtl-xschem` runs and the gate-level symbol before `generate-xspice`, so a `make all` on a macro that lacks one stops there and says so. Wire the Xschem testbenches to the finished symbols afterwards, because their pins are what the testbenches connect to by coordinate. See [Build the Xschem Symbol](counter/README.md#build-the-xschem-symbol).
3. Update `CLOCK_PORT` and `DIE_AREA` in `flow/librelane/config.yaml`, the pin placement in `flow/librelane/pin_order.cfg`, and the constraints in `impl.sdc` and `signoff.sdc`. `pin_order.cfg` takes no comments. LibreLane reads `#` with an uppercase `N`, `S`, `E` or `W` after it as a side, also with a space between and at the start of a longer word, so `# East pins` and a trailing `# Status` switch the side. The other words are pin patterns, except `$<n>` (virtual pins) and `@<annotation>`, so `# pins` adds the patterns `#` and `pins`, which LibreLane only warns about, or stops the run above the first side. It anchors each pattern at both ends and stops on a pin that two patterns match, so `pwm_o.*` also takes `pwm_oe_o`, while `pwm_o\[\d+\]` takes only the bus.
4. Rewrite the testbenches in `testbenches/verilog/`, `testbenches/cocotb/` (with the port list of the timed gate-level wrapper `<TOP>_sdf.sv`) and `testbenches/xschem/`, the signal lists of the wave views `<TOP>_tb.gtkw` and `<TOP>_tb.surf.ron` next to them, and the plot script in `testbenches/xschem/plot_simulations/`. An Xschem testbench that cannot drive the new design, for example because the design needs bus writes, can go together with its line in `sim-all`.
5. Update `DUT_SRCS` in `fpga/dut.mk` and the pin constraint file in each `fpga/<board>/` you care about to the ports of the new design. Delete the board folders you do not need, the dispatcher derives its board list from the folders that are there, and keep `BOARD` in `fpga/Makefile` on one that is left, since `make all` builds it. A macro without FPGA emulation deletes `fpga/` together with the `build-fpga` target, its line in `all` and the `fpga` line of `clean`. See [fpga/README.md](counter/fpga/README.md).
6. Rewrite `README.md`, `fpga/README.md` and `render/blender/README.md`.


### Register the Macro at the Chip Top-Level

There is no central macro list. A new macro is added in these places, all relative to the repository root, and replacing the example counter or inverter deletes its lines in the same places:

1. `Makefile`: a `build-<NAME>` target, its line in `build-macros`, a `clean` line in `clean-all`, and its lines in `regression`, the CI smoke test. For `sim-gl-power-cocotb`, a macro hardened as a netlist adds its final netlist to `POWER_NETLISTS` and its cell name with its nominal SPEF to `POWER_MACRO_SPEFS`, and a hard macro with power data adds its Liberty file of the default corner to `POWER_LIBS`. A macro left out counts as 0 W in the report, without an error. `LINT_VERILOG_FILES` lists the Verilog stub (`final/vh/`) of every macro for `lint-verilog`. Every macro adds its cell and its final GDS to `MACRO_GDS` for `check-macro-xor`.
2. `rtl/chip_core.sv`: instantiate the macro.
3. `flow/librelane/config.yaml`: a `MACROS` entry with the view paths (`dir::../../macros/<NAME>/final/...`) and the instance placement. The placement coordinates of an analog or a LibreLane macro must be multiples of the routing track pitches, see [doc/floorplan.md](../doc/floorplan.md). A macro that moves the chip onto other pads also changes the pad lists `PAD_*` there, the `PINOUT` and `GUARDED_PINS` of [packaging/config.yaml](../packaging/config.yaml) and the PREP-IC project [doc/prep-ic/chip_top.json](../doc/prep-ic/chip_top.json), and for analog pads the net rules `RSZ_DONT_TOUCH_LIST`, `NON_DEFAULT_RULES`, `DRT_ASSIGN_NDR` and `DRT_DISABLE_AUTO_TAPER` in `config.yaml`.
4. `flow/librelane/pdn_cfg.tcl`: a `define_pdn_grid -macro` block when the power pins of the macro are not on the layers of the default grid, see the `inverter_top` blocks at the end of the file.
5. `flow/lvs/config.yaml`: the powered netlist of a digital macro (`macros/<NAME>/final/pnl/<TOP>.pnl.v`) under `verilog`, or the two LVS netlists of an analog macro (`macros/<NAME>/netlist/schematic/<TOP>_klayout.cdl` and `<TOP>_magic.spice`) under `cells`. Without them the top-level LVS stops with the name of the macro.
6. `flow/eqy/chip_top.eqy`: the stub of the macro (`macros/<NAME>/final/vh/<TOP>.vh`) in the `read_verilog -lib` lines of both sides, and its cell in the `expose -evert` lines of both sides.
7. `schematic/xschem/xschemrc`: a `source` line for the `xschemrc` of the new macro, without it the symbols of the macro do not resolve at the chip top-level.
8. `schematic/xschem/chip_top.sch`: place the symbol of the macro.
9. `testbenches/cocotb/chip_top_tb.py`: the `sources` list names the netlist or RTL and the stub of every macro. `AMS_MACRO_DIR`, `AMS_MACRO` and `AMS_INSTANCES` name the analog macro that `make sim-ams-cocotb` simulates in ngspice, and the tests `test_ams_*` check it. The target takes one macro with any number of instances. Its signal pins need the direction `INPUT` or `OUTPUT` in the LEF and names without an index, its supplies are `VDD` and `VSS`, and the ngspice deck loads only the models of the LV MOS and the resistors. A chip without such a macro deletes the `sim-ams-cocotb` lines of `sim-all` and `regression` in the `Makefile`.
10. `flow/current_density/chip_top.yaml`: a `views` entry with the current view `../../macros/<NAME>/final/current/<NAME>_top.yaml`, so that `make check-current-density` counts the currents of the macro's pins.
11. The documentation: [doc/floorplan.md](../doc/floorplan.md), [doc/specifications.md](../doc/specifications.md), [doc/pinout.md](../doc/pinout.md) when pins change, and the top-level `README.md`.

`.gitignore` and `REUSE.toml` need no line: their `macros/*/` patterns already cover the build outputs and the files without a license header of every macro, so a new macro passes `reuse lint` and keeps its simulation outputs out of `git status` from the first build. Add the macro to git before running `reuse lint`: git does not report the ignored paths inside a folder it does not track yet, so the lint lists the build outputs of an untracked macro.
