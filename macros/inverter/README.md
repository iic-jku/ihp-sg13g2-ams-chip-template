# ihp-sg13g2 Inverter

<p align="center">
  <a href="render/img/inverter_top_white.png">
    <img src="render/img/inverter_top_white.png" alt="Render of the ihp-sg13g2 inverter layout (54um x 82um)" width=70%>
  </a>
  <br>
  <em>Render of the ihp-sg13g2 inverter layout (54um x 82um).</em>
</p>

The top cell `inverter_top` is 54.18 µm × 81.92 µm and holds four `inverter` instances. A `VSS` ring frames them and a `VDD` ring sits inside it, both 2.2 µm wide, with the horizontal segments on Metal5 and the vertical segments on TopMetal1, joined by a 2 × 2 `TopVia1` array at each of the eight ring corners. The rails of the four inverters reach the vertical segments on Metal3 through ten via stacks up to TopMetal1. TopMetal2 is deliberately kept out of the macro, because it is the horizontal layer of the chip's power grid: the chip's TopMetal2 stripes cross the macro and feed the ring through the `inverter_top` grid in [pdn_cfg.tcl](../../flow/librelane/pdn_cfg.tcl), see [doc/floorplan.md](../../doc/floorplan.md).


## Directory Structure

<details>
<summary>Show Directory Structure</summary>

```text
📁 inverter/
├─ 📁 final/
│  ├─ 📁 gds/
│  │  └─ inverter_top.gds
│  ├─ 📁 lef/
│  │  └─ inverter_top.lef
│  ├─ 📁 lib/
│  │  └─ inverter_top.lib
│  └─ 📁 vh/
│     └─ inverter_top.vh
├─ 📁 layout/
│  ├─ *.gds
│  ├─ *.klay.gds
│  └─ inverter_top.gds
├─ 📁 netlist/
│  ├─ 📁 layout/
│  │  ├─ *.cir
│  │  ├─ *.ext.spc
│  │  ├─ inverter_top_klayout.cir
│  │  └─ inverter_top_magic.ext.spc
│  ├─ 📁 pex/
│  │  ├─ *.spice
│  │  ├─ inverter_top_klayout_pex_*.spice
│  │  └─ inverter_top_magic_pex_*.spice
│  └─ 📁 schematic/
│     ├─ *.cdl
│     ├─ *.spice
│     ├─ inverter_top_klayout.cdl
│     └─ inverter_top_magic.spice
├─ 📁 render/
│  ├─ 📁 blender/
│  └─ 📁 img/
│     ├─ inverter_top_black.png
│     └─ inverter_top_white.png
├─ 📁 schematic/
│  └─ 📁 xschem/
│     ├─ *.sch
│     ├─ *.sym
│     ├─ inverter_top.sch
│     ├─ inverter_top.sym
│     ├─ inverter_top_pex.sym
│     └─ xschemrc
├─ 📁 scripts/
│  ├─ 📁 layout/
│  │  ├─ inverter.py
│  │  └─ inverter_top.py
│  ├─ 📁 sizing/
│  │  ├─ 📁 data/
│  │  ├─ 📁 figures/
│  │  ├─ lookup_commands.ipynb
│  │  └─ sizing_inverter.ipynb
│  ├─ check_boundary.py
│  └─ check_pex_ports.py
├─ 📁 testbenches/
│  └─ 📁 xschem/
│     ├─ 📁 plot_simulations/
│     │  ├─ 📁 data/
│     │  ├─ 📁 figures/
│     │  ├─ ngspice2python.py
│     │  ├─ plot_inverter.py
│     │  └─ plot_inverter_top.py
│     ├─ *_tb_*.sch
│     ├─ inverter_tb_ac_ol.sch
│     ├─ inverter_tb_tran.sch
│     ├─ inverter_tb_dc_vout.sch
│     ├─ inverter_top_tb_current.sch
│     ├─ inverter_top_tb_tran.sch
│     └─ xschemrc
├─ 📁 verification/
│  ├─ 📁 cace/
│  │  ├─ 📁 results/
│  │  ├─ 📁 scripts/
│  │  ├─ 📁 templates/
│  │  └─ inverter.yaml
│  ├─ 📁 chipify/
│  │  ├─ 📁 datasheets/
│  │  │  ├─ inverter_corners.yaml
│  │  │  └─ inverter_mismatch.yaml
│  │  ├─ 📁 templates/
│  │  ├─ project.yaml
│  │  ├─ settings.json
│  │  └─ xschemrc
│  ├─ 📁 drc/
│  │  ├─ 📁 *.klayout.drc/
│  │  ├─ 📁 *.magic.drc/
│  │  ├─ 📁 inverter_top.klayout.drc/
│  │  └─ 📁 inverter_top.magic.drc/
│  └─ 📁 lvs/
│     ├─ 📁 *.klayout.lvs/
│     ├─ 📁 *.magic.lvs/
│     ├─ 📁 inverter_top.klayout.lvs/
│     └─ 📁 inverter_top.magic.lvs/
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

The `sim-xschem` target accepts an optional `TB=<testbenchname>` parameter (default: `<CELL>_tb_tran`), and `sim-view-xschem` an optional `SCRIPT=<scriptname>` parameter (default: `plot_<CELL>`).

All targets that operate on a specific cell accept an optional `CELL=<cellname>` parameter. The default is the top-level cell (`inverter_top`).

```sh
make <target> [CELL=<cellname>] [LAYOUT_SOURCE=<script|manual>] [EXT_MODE=<1|2|3>] [CTHRESH=<fF>] [THRESHOLD=<mOhm>] [MINRES=<mOhm>] [MINDELAY=<ps>] [DRC_LEVEL=<precheck|macro|regular>] [GDSCHECK_SUITE=<suite>|GDSCHECK_DECKS=<decks>] [DRC_JOBS=<n>] [EV_PRECISION=<digits>]
```


### PDK Guard

Every target except `help` and `clean` needs the `ihp-sg13g2` PDK. A wrong `$PDK`, for example `ihp-sg13cmos5l` from the sibling CMOS5L template, silently mixes technologies: DRC and LVS run against the wrong rule deck, Magic reads the wrong `magicrc`, and the results look valid. The Makefile therefore compares `$PDK` against `REQUIRED_PDK` once when it is parsed, before any target runs:

```sh
$ sak-pdk ihp-sg13cmos5l
$ make klayout-drc
Makefile:31: *** PDK is "ihp-sg13cmos5l", but this macro needs "ihp-sg13g2". Run `sak-pdk ihp-sg13g2` in this shell and retry, or pass REQUIRED_PDK= to skip this check.  Stop.
```

The check is a parse-time conditional at the top of the Makefile, not a prerequisite of each target, so it costs nothing and cannot be forgotten when a target is added. `help` and `clean` are exempt, so the usage text and the cleanup still work under any PDK. `open` is not exempt: it launches Xschem, KLayout and Magic, which all read the selected PDK.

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


### Layout Sources and the Exported Tapeout GDS

`layout/<TOP>.klay.gds` is the source of truth. It is the KLayout editing source: it references the PDK PCells and pulls the `inverter` cell in as a library through `layout/<TOP>.klay.klib`, so every device is still live and editable. `layout/<TOP>.gds` is exported from it with `File > Export Layout For Tapeout`, which resolves every PCell and library reference into a static cell, and it is what every build and sign-off target reads. The KLayout Python scripts in [`scripts/layout/`](scripts/layout/) write the same files, see [Generate the Layout with KLayout Python Scripts](#generate-the-layout-with-klayout-python-scripts).

> [!IMPORTANT]
> Re-export after every layout change and never hand-edit `layout/<TOP>.gds`. Keeping the two in step by editing both is how they drift apart, and the drift is invisible because the sign-off targets only look at the exported file.

The export re-evaluates the PCells against the **installed** PDK, so device geometry can change even though nobody touched the editing source, and the exported file is the only place that shows it. The sibling SG13CMOS5L template hit this for real: for the identical stored parameters its `SG13_dev` `pmos` draws the `NWell` (`31/0`) 0.11 µm tighter on every side than the geometry frozen into its exported GDS, which pulled the two mirrored pmos wells away from the hand-drawn `NWell` straps that bridge them and produced four `NW.b1` markers (min. PWell width between NWell regions) that no sign-off target saw. Measured on the 2026.12 container (PDK `141fa84`), this PDK still draws the wider well, so the two are not interchangeable: a layout carried between the templates has to be re-exported under the target PDK and re-checked, not copied. Re-run DRC, LVS and PEX after every export.


### Generate the Layout with KLayout Python Scripts

```sh
make klayout-script CELL=inverter     # the unit cell
make klayout-script-all               # the unit cell, then the macro
```

Two KLayout Python scripts in [`scripts/layout/`](scripts/layout/) draw the hand-drawn layout again, run in batch mode. The committed layout files are their output:

| Script | Writes | Floorplan |
| --- | --- | --- |
| [`inverter.py`](scripts/layout/inverter.py) | `layout/inverter.gds` | the `nmos` row (`M1`) below the `pmos` row (`M2`), each one `SG13_dev` PCell whose outer fingers are the dummies `Mdummy1` and `Mdummy2`, the `VSS` and `VDD` rails on Metal1 to Metal3 below and above the rows, the drains on Metal3 combs joined by the `vout` bar, and the gates on two poly straps that Metal2 risers tie to the `vin` bar |
| [`inverter_top.py`](scripts/layout/inverter_top.py) | `layout/inverter_top.klay.gds`, `layout/inverter_top.klay.klib`, `layout/inverter_top.gds` | four unit cells, every second one mirrored so that neighbours share a rail, inside the `VSS` and `VDD` rings on Metal5 (horizontal bars) and TopMetal1 (vertical bars), `vin<n>` on Metal2 at the left edge, `vout<n>` on Metal3 at the right edge, and `NWell` straps between the facing pmos rows |

- The PCells stay live in `inverter.gds` and `inverter_top.klay.gds`, so both open and edit in KLayout as if drawn by hand. `inverter_top.gds` is written without PCell context, as `File > Export Layout For Tapeout` does.
- Every coordinate follows from the device sizes of the schematic, the positions read back from the placed PCells and a few named constants. Two of them keep details of the hand drawing: the 1 µm supply pins of the unit cell sit 10 nm off its centre line, and the pmos drain via stacks right of the centre sit 0.19 µm higher than those left of it.
- The scripts write no timestamps, so a rerun gives the same bytes and `git status` shows only real changes.
- A script run overwrites all four files, a hand edit in KLayout included, and `make all` starts with one. For a layout drawn or edited by hand, set `LAYOUT_SOURCE ?= manual` at the top of the `Makefile`, or pass `LAYOUT_SOURCE=manual`: `klayout-script` and `klayout-script-all`, and so `make all` and the regression, then leave the layout as it is.
- Like an export, a script run evaluates the PCells of the installed PDK. Rerun DRC, LVS and PEX after a PDK update.


### Layout File Extension Usage

The Makefile defines a `_GDS_EXT` variable that auto-selects the layout file extension: it prefers `.gds` when available, and falls back to `.klay.gds` otherwise.

- Targets that use `layout/<name>.$(_GDS_EXT)` and work with either `.gds` or `.klay.gds` (the `sak` scripts derive the GDS top cell name from the `<name>.klay.gds` naming convention):
  - `klayout-lvs`
  - `klayout-drc`
  - `klayout-pex`
  - `magic-lvs`
  - `magic-drc`
  - `magic-pex`
  - `gdscheck-drc`

- Build targets always use `layout/<name>.gds`:
  - `check-boundary`
  - `lef`
  - `copy-gds`
  - `render-gds`


### Run Xschem Testbench Simulation

Runs a single Xschem testbench in batch mode (no display): saves the schematic, exports the netlist to `testbenches/xschem/simulations/`, and runs the simulator.

The target netlists the testbench with `xschem netlist` and then invokes `ngspice -b` directly instead of using `xschem simulate`. `xschem simulate` would spawn an interactive ngspice in a terminal detached from `make`: the target would return immediately, the result would never be checked, and the process (with its X server) would leak. Running the simulator directly makes `make` block until the run finishes and see its exit status.

Because the run is headless, the `plot` commands in a testbench's `.control` block are a no-op and no plot windows appear. Every testbench instead exports its results with `wrdata` to `testbenches/xschem/plot_simulations/data/`, from where they are plotted with `sim-view-xschem`.

The testbench is selected with the `TB` variable, given without the `.sch` extension (default: `<CELL>_tb_tran`):

```sh
make sim-xschem                     # run the default testbench (inverter_top_tb_tran)
make sim-xschem TB=<testbenchname>  # run another testbench
```

For example:

```sh
make sim-xschem TB=inverter_tb_ac_ol
make sim-xschem TB=inverter_tb_tran
make sim-xschem TB=inverter_tb_dc_vout
make sim-xschem TB=inverter_top_tb_tran
```

All available testbench schematics are located in `testbenches/xschem/`. Generated netlists are written to `testbenches/xschem/simulations/`.

Every testbench pulls in a FET `.save` file through its `SAVE` code block (for example `.include inverter_tb_ac_ol.save`). That file lists the operating-point parameters of every transistor (`ids`, `gm`, `gds`, `vth` and so on), which the `annotate_fet_params` symbols and the `Annotate OP` launcher read back from the raw file. The include uses the bare file name, so it resolves inside `testbenches/xschem/simulations/`, where ngspice runs. Both `sim-xschem` and the schematic's `Simulate` launcher write the file on every run, so it always matches the devices currently in the schematic and a fresh clone needs no manual export. Xschem's **IHP > Create FET .save file** menu entry writes the same file by hand.


### Plot Xschem Simulation Results

Plots simulation results using the Python script selected by `SCRIPT`, given without the `.py` extension (default: `plot_<CELL>`):

```sh
make sim-view-xschem                      # run the default plotting script (plot_inverter_top)
make sim-view-xschem SCRIPT=<scriptname>  # run another plotting script
```

The target runs `SHOW_PLOTS=1 python3 testbenches/xschem/plot_simulations/<SCRIPT>.py`. Every script writes its figures to `testbenches/xschem/plot_simulations/figures/`. Run through `sim-view-xschem`, the script additionally opens the plot windows when a display is available (e.g. the container's X/VNC session). Headless, only the figures are written.

Examples:

```sh
make sim-view-xschem SCRIPT=plot_inverter_top
make sim-view-xschem SCRIPT=plot_inverter
```


### CACE Simulations

Runs [CACE](https://github.com/fossi-foundation/cace) characterization for the inverter macro using `verification/cace/inverter.yaml`.

The `sim-cace` target runs these parameter sets in sequence, in one CACE run:
- `ac_mm_params`
- `ac_mc_params`
- `ac_params`

The one run lists every result in its `summary.md`. The parameters run one at a time (`--parallel-parameters 1`) and in this order, since `ac_mm_params` and `ac_mc_params` both write `verification/cace/scripts/inverter_tb_ac.csv` and the file has to keep the Monte Carlo data.

The summary of the run and selected result plots are copied to `verification/cace/results/inverter/`. At the end, `_runs`, `_docs`, and `netlist` under `verification/cace/` are removed.

Run with:

```sh
make sim-cace
```

Results are saved to:
- `verification/cace/results/inverter/`
  - `summary.md`: every parameter with its limits, values, and pass/fail status
  - `Adc_ol_dB_mm.png`, `fcu_mm.png`
  - `Adc_ol_dB_mc.png`, `fcu_mc.png`
  - `Adc_ol_dB_vs_vdd.png`, `fcu_vs_vdd.png`

> [!NOTE]
> CACE characterizes the finished inverter. To sweep device sizes quickly during the design, the PDK ships the Xschem testbench `inv_sweep_tb.sch` in `$PDK_ROOT/ihp-sg13g2/libs.tech/xschem/sg13g2_tests/`. [IHP-Open-PDK PR 546](https://github.com/IHP-GmbH/IHP-Open-PDK/pull/546), which added it, shows the testbench and its plots.
> A `Ctrl`-click on its `SimulatePARALLEL` launcher runs `ngspice_parallel_sweep.py` from the same folder, which simulates every combination of the parameters swept in the `SWEEP_SETTINGS` code block on `nr_workers` parallel ngspice processes, writes the results to `simulations/results/` and plots them with Matplotlib.
> The script reads the netlist from `./simulations/` and the PDK folder is read-only, so copy the testbench into `testbenches/xschem/` and start Xschem there. Set `nr_workers` to the number of CPU cores of your machine, the example sets 50.
> The sweep runs only from the GUI, no Makefile target calls it.
> To size a circuit across corners, the container ships [PyOPUS](https://codeberg.org/arpadbuermen/PyOPUS) with an `ihp-sg13g2` example, a Miller OTA simulated with VACASK, in `$TOOLS/pyopus/demo/design/miller-vacask-ihp/`. Copy that folder with `cp -r` to a folder of its own and run `mpirun -n 4 python3 02-nominal-design.py` there, which sizes the OTA in the typical corner in minutes, or `03-corner-based-design.py`, which sizes it in 17 corners and takes about an hour or longer on a laptop.


### Chipify Simulations

Runs the [Chipify](https://github.com/iic-jku/chipify) datasheets in `verification/chipify/datasheets/` on the testbench templates in `verification/chipify/templates/`:

| Datasheet | Cases | Testbenches |
| --- | --- | --- |
| `inverter_corners.yaml` | 45: 5 MOS corners x 3 supply voltages (1.4 V, 1.5 V, 1.6 V) x 3 temperatures (-40 °C, 27 °C, 100 °C) | `inverter_tb_ac_ol`, `inverter_tb_dc_vout`, `inverter_tb_tran` |
| `inverter_mismatch.yaml` | 200 seeds of the `tt_mismatch` corner at 1.5 V and 27 °C | `inverter_tb_ac_ol`, `inverter_tb_dc_vout` |

Run with:

```sh
make sim-chipify
```

The limits are the ones of the CACE datasheet, an open-loop gain of at least 3 dB and a cut-off frequency of at least 1 MHz. The target fails when a case misses a limit or ends with an error (`--strict`).

Results are saved to `verification/chipify/out/`, which git ignores:
- `<datasheet>/simulation_results.csv`: one row per case with its parameters, measurements, and verdicts
- `<datasheet>/analysis_data/`: the waveforms of every case
- `<datasheet>/reports/<timestamp>/`: the plots (SVG) and the PDF report that the `reports:` block of the datasheet asks for
- `reports/<timestamp>/`: one PDF report over both datasheets

To look at the waveforms and results interactively, open the project in the Chipify GUI, which needs the container's X/VNC session:

```sh
make sim-view-chipify
```

To replay one case of a finished run, for example a mismatch outlier, pass its `run_id` from `simulation_results.csv`, or from `history/run_<timestamp>.csv` for an earlier run. The cases count from 0 and the seeds from 1, so case 72 is seed 73, the lowest gain of the 200:

```sh
make sim-chipify-case CASE=72                              # newest finished make sim-chipify run of inverter_mismatch
make sim-chipify-case CASE=3 DATASHEET=inverter_corners    # another datasheet
make sim-chipify-case CASE=72 RUN=20261229_140511          # an earlier run in out/<datasheet>/history/
```

The target uses the datasheet and the netlists that Chipify archived with the run, so the case comes back after an edit of the schematic or the datasheet. The seed alone does not bring it back: Ngspice draws the mismatch in the order of the netlist, so in a netlist with another device order a device gets the draw of another one. The PDK models, extracted netlists and `settings.json` with the time limit are not archived, so replay a case with the PDK and the settings of its run. The target prints the measurements with their verdicts and succeeds also when the case misses a limit. The netlists, logs and waveforms go to `out/<datasheet>/debug/run_<timestamp>.datasheet/case_<run_id>/`.

To run a part of the sweep, call Chipify in its folder:

```sh
cd verification/chipify
chipify-cli --batch datasheets --only inverter_corners   # one datasheet
chipify-cli -c inverter_corners.yaml --case 0            # one case, keeps its netlists and logs in out/debug/
```

The templates are copies of `inverter_tb_ac_ol`, `inverter_tb_dc_vout` and `inverter_tb_tran` from `testbenches/xschem/`. Chipify renders each netlist as a Jinja2 template, so the swept values are placeholders: `{{ VDD }}`, `{{ temp }}`, `{{ Cload }}` and `{{ seed }}` in the `NGSPICE` block and the MOS corner `mos_{{ corner_mos }}` in the `MODEL` block. The copies leave out the operating point, the raw files, the plots, the data export, the `.save` file and the spare instances with the PEX `.include`, since Chipify collects the measurements and waveforms itself. When you change one of the three testbenches, carry the change into its template. To open a template in Xschem, start Xschem in `verification/chipify/` with `xschem templates/<tb>.sch`, so that it reads the `xschemrc` that Chipify uses.


### Simulate All

Runs all simulation steps in sequence:
- `make sim-xschem TB=inverter_tb_ac_ol`
- `make sim-xschem TB=inverter_tb_tran`
- `make sim-xschem TB=inverter_tb_dc_vout`
- `make sim-xschem TB=inverter_top_tb_tran`
- `make sim-cace`
- `make sim-chipify`

Invoke with:

```sh
make sim-all
```

> [!NOTE]
> The `sim-view-xschem` and `sim-view-chipify` targets are intentionally **not** called by `sim-all`.
> They open the generated Python figures and the Chipify GUI, which block the shell until the window is closed.
> They are designed for interactive use and must be called manually after the simulation has completed.


### Build Top Cell

Builds the top-level cell deliverables in sequence: PR boundary check, LEF export, LIB generation, Verilog stub generation, GDS copy, and layout image rendering:

```sh
make build-top
```


### PR Boundary Check

Checks that the top cell of `layout/<TOP>.gds` draws the PR boundary box on layer 189 (`prBoundary`). `build-top` runs it first:

```sh
make check-boundary
```

The chip flow derives the bounding box of every macro from this layer: Magic maps all datatypes of layer 189 to its boundary, and LibreLane's `Magic.StreamOut` runs `get_bbox.tcl` on every macro it places. A layout without the box fails the whole chip build with `Failed to extract PR boundary from GDSII view of macro '<TOP>'`, two flows away from the layout that caused it. Treat the box as part of the layout: never delete it as clutter, keep it in the KLayout editing source (`<TOP>.klay.gds`) so every re-export carries it, and hide it at render time with `sak-render.py -x` if it spoils a chip shot. The check runs [`scripts/check_boundary.py`](scripts/check_boundary.py), which also warns when the drawn geometry extends beyond the boundary box.


### Export LEF

Exports a LEF file (`final/lef/<TOP>.lef`) from the top-level layout GDS in `layout/` using Magic with the `-hide` option. It also sets the direction of the signal pins, because the GDS carries no port attributes and the chip flow takes a pin without a direction for a signal input:

```sh
make lef
```

`-hide` writes one `PORT` per labelled pin rectangle (`<Metal>.pin`, datatype 2) and turns the rest of the macro into obstruction. Draw the pin rectangles of the power ring so that they do not overlap on one layer: rectangles that merge into an L shape are dropped from the LEF without a warning, and the chip flow then cannot connect the ring (`PDN-0232`, the macro grid contains no shapes). The `inverter_top` ring puts its horizontal segments on Metal5 and its vertical ones on TopMetal1, so the four segments of a supply net never overlap within a layer, and TopMetal2 stays free for the top-level power stripes, which cross the macro and land TopVia2 on the TopMetal1 segments. Check that `final/lef/<TOP>.lef` lists all four segments of each supply net as `PORT` after a layout change, two on `Metal5` and two on `TopMetal1`.


### Liberty Timing Library

Generates a Liberty timing library stub (`final/lib/<TOP>.lib`) with default threshold settings for the top-level cell:

```sh
make lib
```


### Verilog Stub

Generates a Verilog stub (`final/vh/<TOP>.vh`) for top-level integration into the LibreLane flow by parsing pins from an extracted PEX netlist in `netlist/pex/`.

The `verilog` target:
- requires one of the following PEX files (run `make magic-pex` or `make klayout-pex` first):
  - `netlist/pex/<TOP>_magic_pex_1.spice`
  - `netlist/pex/<TOP>_magic_pex_2.spice`
  - `netlist/pex/<TOP>_magic_pex_3.spice`
  - `netlist/pex/<TOP>_klayout_pex_1.spice`
  - `netlist/pex/<TOP>_klayout_pex_2.spice`
  - `netlist/pex/<TOP>_klayout_pex_3.spice`
- auto-selects the first existing file from the list above
- reads the `.subckt <TOP>_pex` pin list (including continuation lines)
- emits recognized supply pins (`VDD`, `VSS`, `VPWR`, `VGND`, `VNB`, `VPB`) as `inout` under `` `ifdef USE_POWER_PINS ``
- classifies signal pins by prefix: `di_*` as `input`, `do_*` as `output`, others as `inout`

```sh
make verilog
```


### Copy GDS

Copies the top-level GDS from `layout/` to `final/gds/`:

```sh
make copy-gds
```


### Render Layout Image

Renders the top-level layout GDS with `sak-render.py` from the [IIC-OSIC-TOOLS](https://github.com/iic-jku/IIC-OSIC-TOOLS) and saves the two images `inverter_top_black.png` and `inverter_top_white.png` (2048 px wide, 4x oversampling) in `render/img/`:

```sh
make render-gds
```


### Design Rule Check (DRC)

Runs DRC on the layout in `layout/`. All three flows use `sak-drc.sh`.

- `klayout-drc`, `magic-drc` and `gdscheck-drc` use `layout/<CELL>.$(_GDS_EXT)` (`.gds` if present, otherwise `.klay.gds`)

Reports are written into per-cell run folders: `verification/drc/<CELL>.magic.drc/` (Magic), `verification/drc/<CELL>.klayout.drc/` (KLayout, `.lyrdb`) and `verification/drc/<CELL>.gdscheck.drc/` (gdscheck, `.lyrdb`). The run folders are wiped at the start of each run, so they always reflect the latest run only.

The `DRC_LEVEL` parameter selects the KLayout DRC level and the gdscheck suite (`sak-drc.sh -l`). It is ignored by `magic-drc`, since Magic has no selectable rule decks and always runs the full rule set compiled into the PDK's Magic tech file:

- `precheck` = the foundry precheck rule set and the pin checks (fast iteration)
- `macro` = block-in-isolation sign-off: the full FEOL and BEOL rules with off-grid, angle, recommended and pin checks, without chip-level density, the extra rules and antenna (default)
- `regular` = full-chip sign-off: all checks, including density, the extra rules and antenna

For the IHP Open-PDK, `sak-drc.sh` passes `--precheck_drc --no_density --no_offgrid --no_angle --disable_extra_rules --no_recommended` for `precheck`, `--no_density --disable_extra_rules` for `macro` and `--antenna` for `regular` to the PDK's `run_drc.py`, which adds the pin checks at every level:

| Check | `precheck` | `macro` _(default)_ | `regular` |
| --- | :---: | :---: | :---: |
| Foundry precheck rule set | ✓ | ✓ | ✓ |
| Pin / label | ✓ | ✓ | ✓ |
| Full FEOL + BEOL rules | – | ✓ | ✓ |
| Off-grid / angle | – | ✓ | ✓ |
| Recommended rules | – | ✓ | ✓ |
| Extra rules | – | – | ✓ |
| Density (full-chip fill) | – | – | ✓ |
| Antenna | – | – | ✓ |

The `DRC_JOBS` parameter (`sak-drc.sh -j`) sets how many jobs one run uses at most, by default 4 (or the CPU count if lower) for KLayout and every CPU the container may use for gdscheck. At `regular`, KLayout runs the four rule sets as parallel processes and writes the reports of the extra rules, the density and the antenna checks into the subfolders `maximal/`, `density/` and `antenna/` of the run folder. The [top-level README](../../README.md#design-rule-check-drc) describes what more jobs change.

**KLayout DRC** runs a KLayout DRC at the selected `DRC_LEVEL`:

```sh
make klayout-drc
make klayout-drc CELL=inverter_top
make klayout-drc CELL=inverter_top DRC_LEVEL=regular
```

**Magic DRC** runs Magic's full DRC on the layout (`sak-drc.sh -m`), hierarchically and without flattening any cell:

```sh
make magic-drc
make magic-drc CELL=inverter_top
```

**gdscheck DRC** runs the standalone [gdscheck](https://github.com/aesc-silicon/gdscheck) engine (`sak-drc.sh -g`) at the selected `DRC_LEVEL`, `GDSCHECK_SUITE` or `GDSCHECK_DECKS`. The levels map onto its built-in suites: `precheck` runs `precheck` (which includes the density rules, so a single macro fails it), `macro` runs `core` (all geometric rules without density and antenna) and `regular` runs `main` (all rules). The `GDSCHECK_SUITE` parameter (`sak-drc.sh -s`) replaces this mapping and also reaches `density`, `antenna` and `recommended`. The `GDSCHECK_DECKS` parameter (`sak-drc.sh -D`) runs single rule decks instead, comma-separated, and `gdscheck list-decks --process ihp-sg13g2` lists them. The layer decks include their fill and density rules, so a deck run can fail on a rule that `macro` does not check: the inverter fails `GDSCHECK_DECKS=activ,gatpoly` on `AFil.g1`.

```sh
make gdscheck-drc
make gdscheck-drc CELL=inverter_top
make gdscheck-drc CELL=inverter_top GDSCHECK_SUITE=recommended
make gdscheck-drc CELL=inverter GDSCHECK_DECKS=cont,via1
```

**gdscheck DRC of all main subcells** runs it for `inverter` and `inverter_top`:

```sh
make gdscheck-drc-all
```

> [!NOTE]
> KLayout is the sign-off DRC, Magic and gdscheck give a second and a third opinion. The `pmos` cell is the `SG13_dev` `pmos` PCell with `guardRingType` `nwell`, which draws an nBuLay ring under the n+ tap ring. Magic reports `NBL.d` against the NWell next to that ring in `inverter_top` ([IHP-Open-PDK#1341](https://github.com/IHP-GmbH/IHP-Open-PDK/issues/1341)), while the KLayout deck and gdscheck pass both cells. Its `NBL.f` between the ring and the PMOS diffusion inside it ([IHP-Open-PDK#954](https://github.com/IHP-GmbH/IHP-Open-PDK/issues/954), which gdscheck passes since [aesc-silicon/gdscheck#51](https://github.com/aesc-silicon/gdscheck/pull/51)) is gone in the `2026.12` image, whose PDK carries the fix [IHP-Open-PDK#1340](https://github.com/IHP-GmbH/IHP-Open-PDK/pull/1340). Until the `NBL.d` fix is in the container, `magic-drc` fails on `inverter_top`, so `magic-verify` and `make all` leave the Magic DRC out. See the [top-level README](../../README.md#design-rule-check-drc) for the background.


### Export Schematic Netlist for LVS

Exports the schematic netlist for LVS from Xschem and places it in `netlist/schematic/`.

The `EV_PRECISION` parameter sets the number of significant digits used by Xschem's `ev` function when calculating device properties (default: 5). Increase this to avoid LVS mismatches caused by floating-point rounding differences between Xschem and KLayout (see [xschem#465](https://github.com/StefanSchippers/xschem/issues/465)).

The `ntap` and `ptap` substrate contacts are ignored during LVS in both flows. `sak-lvs.sh` runs KLayout LVS with the `--disable_tap_extraction` option so it does not extract `ntap` and `ptap` devices from the layout (matching Magic + Netgen LVS).

KLayout uses CDL netlists, while Magic uses SPICE netlists. Accordingly, `klayout-lvs-netlist` uses the Xschem commands `set spiceprefix 1`, `set lvs_netlist 1`, `set top_is_subckt 1`, and `set lvs_ignore 1`, while `magic-lvs-netlist` uses `set spiceprefix 1`, `set lvs_netlist 0`, `set top_is_subckt 1`, and `set lvs_ignore 1`. Hence, switching between CDL and SPICE netlists can be done with `lvs_netlist`.

To extract a CDL schematic netlist for KLayout LVS, use:
```sh
make klayout-lvs-netlist
make klayout-lvs-netlist CELL=inverter_top
make klayout-lvs-netlist EV_PRECISION=5
```

To extract a SPICE schematic netlist for Magic + Netgen LVS, use:
```sh
make magic-lvs-netlist
make magic-lvs-netlist CELL=inverter_top
make magic-lvs-netlist EV_PRECISION=5
```


### Layout Versus Schematic (LVS)

Exports the schematic netlist from Xschem, then runs LVS. Compares the layout in `layout/` against the schematic netlist in `netlist/schematic/`.

- `klayout-lvs` and `magic-lvs` use `layout/<CELL>.$(_GDS_EXT)` (`.gds` if present, otherwise `.klay.gds`)

Both flows use `sak-lvs.sh` and write their reports into per-cell run folders: `verification/lvs/<CELL>.magic.lvs/` (Magic + Netgen) and `verification/lvs/<CELL>.klayout.lvs/` (KLayout, `.lvsdb`). The run folders are wiped at the start of each run, so they always reflect the latest run only. The extracted layout netlist is moved to `netlist/layout/`.

**KLayout LVS** uses `sak-lvs.sh` (KLayout mode `-k`), which wraps `run_lvs.py` from the IHP Open-PDK:

```sh
make klayout-lvs
make klayout-lvs CELL=inverter_top
```

**Magic + Netgen LVS** uses `sak-lvs.sh` (Magic + Netgen mode `-m`, the default), which extracts the layout netlist with Magic and compares it against the schematic netlist with Netgen, using the Netgen setup from the IHP Open-PDK:

```sh
make magic-lvs
make magic-lvs CELL=inverter_top
```


### Build Xschem PEX Symbol

Builds the Xschem symbol the PEX flow needs, `schematic/xschem/<CELL>_pex.sym`, from the regular cell symbol `schematic/xschem/<CELL>.sym`:

```sh
make symbol-pex                  # build inverter_top_pex.sym from inverter_top.sym
make symbol-pex CELL=<cellname>  # build the PEX symbol of another cell
```

The generated symbol is a verbatim copy of `<CELL>.sym` with a single change: `type=subcircuit` becomes `type=primitive`. Everything else (pin boxes and their order, `format`, `spectre_format`, `template`, graphics) is inherited, which is exactly what the PEX flow needs:

- **`type=primitive`** stops Xschem from descending into a schematic of the same name. There is no `<CELL>_pex.sch`, so the instance line is emitted as it stands and the subcircuit comes from the `.include`d PEX netlist instead.
- **`format="@name @pinlist @symname"`** makes the instance reference `@symname`, which resolves to `<CELL>_pex`, exactly the `.subckt` name the PEX flow writes.
- **The pin order** is what `sak-pin-reorder.py` reorders the extracted netlist to, so it has to be the one of the cell symbol.

`symbol-pex` runs automatically at the start of `klayout-pex` and `magic-pex`, so the symbol is rebuilt from the current `<CELL>.sym` before every extraction and cannot go stale when a pin is added, removed or renamed. Calling it by hand is only needed to refresh the symbol without re-running an extraction. Anything added to the generated file by hand is lost at the next extraction, so make the change in `<CELL>.sym` instead.

If `<CELL>.sym` does not exist, the target prints a note and does nothing, which leaves the PEX targets running without a pin reorder just as before. It fails only when `<CELL>.sym` declares neither `type=subcircuit` nor `type=primitive`.

> [!NOTE]
> Every symbol in this project also carries `spectre_format="@name ( @pinlist ) @symname"`. Xschem writes that line itself whenever a symbol is built from a schematic's pin list (key `a`, `make_sym.awk`), and it is read **only** by the Spectre netlister, which is also the one that drives VACASK (`xschem.tcl` configures `vacask "$N"` as the default simulator for `netlist_type spectre`). The SPICE netlister used for ngspice ignores it, so it has no effect on any target in this Makefile.
> Do not strip it: without it, instances of the symbol are **silently dropped** from a Spectre/VACASK netlist and the `subckt` line of the symbol itself comes out with an empty port list, with no warning at all.


### Parasitic Extraction (PEX)

Runs parasitic extraction on the layout in `layout/`. The extracted SPICE netlist is written to `netlist/pex/`.

- `klayout-pex` and `magic-pex` use `layout/<CELL>.$(_GDS_EXT)` (`.gds` if present, otherwise `.klay.gds`)

The extracted SPICE filenames include the selected extraction mode:
- `klayout-pex` writes `netlist/pex/<CELL>_klayout_pex_<EXT_MODE>.spice`
- `magic-pex` writes `netlist/pex/<CELL>_magic_pex_<EXT_MODE>.spice`

The `EXT_MODE` parameter selects the extraction mode:
- `1` = C-decoupled
- `2` = C-coupled
- `3` = full-RC (default)

> [!NOTE]
> For `klayout-pex`, `EXT_MODE=1` (C-decoupled) runs kpex in its mode `C`, which replaces each coupling capacitance by its full value from both nets to the substrate.

The `.subckt` name in the extracted SPICE file is `<CELL>_pex`: both targets set it via the `sak-pex.sh` option `-n <CELL>_pex`.

Both targets start by running `symbol-pex` (see above), so `schematic/xschem/<CELL>_pex.sym` always reflects the current cell symbol. The `.subckt` pin order in the extracted SPICE file is then reordered with `sak-pin-reorder.py` (installed in the IIC-OSIC-TOOLS container) to match that symbol's pin positions. This ensures the PEX netlist can be used directly with the corresponding Xschem symbol for simulation regardless of the selected `EXT_MODE`.

Both targets finish by running [`scripts/check_pex_ports.py`](scripts/check_pex_ports.py) on the netlist they just wrote. It verifies that every pin of the `.subckt` really reaches the circuit, and fails the target otherwise. Three cases are caught:

- A port that is declared in the `.subckt` line but referenced by no element at all. Whatever is wired to that pin from outside is then left floating.
- A port whose net was split into `<port>.t<n>` and `<port>.n<n>` fragments by `extresist` (`EXT_MODE=3`), where none of the fragments is connected back to the port. The pin is then dangling even though the fragments themselves are wired up.
- A port that reaches no device while nothing drives a device terminal on an internal net, for example an emitter or a bulk that the extraction cut off from its pin. A port without a device is fine by itself, such as the well or the substrate of an isolated device. A node between two MOS or two resistors in series counts as driven, also when the netlist names it the same end of both, so an unused input pin, which reaches no transistor, passes. A node that devices in parallel share does not count, since their other ends sit on one net. A pin cut at a node between devices in series, such as the tap of a resistor divider, therefore passes as well.

All three produce a netlist that ngspice reads without a single warning while the cell behaves completely differently in simulation, so the check is worth the two seconds it costs. It can also be run by hand on any SPICE netlist:

```sh
python3 scripts/check_pex_ports.py netlist/pex/inverter_top_magic_pex_2.spice
python3 scripts/check_pex_ports.py -v netlist/pex/*.spice     # -v also prints the size of each subcircuit
```

**KLayout PEX** uses `sak-pex.sh -k`, which extracts with the 2.5D engine of `kpex`. Both come with the image from `2026.11` on (kpex 0.10.0):

```sh
make klayout-pex
make klayout-pex CELL=inverter_top
make klayout-pex CELL=inverter_top EXT_MODE=3
```

On top of the extraction the target does four things:

- It passes the CDL netlist of `klayout-lvs-netlist` as schematic (`sak-pex.sh -S`), so that kpex checks its own LVS netlist against the device classes and totals of the schematic. A mismatch fails the target in full-RC (`EXT_MODE=3`) and is only a warning in `EXT_MODE=1` and `2`. A cell without a schematic gets a dummy one.
- It keeps MIM and MOM capacitors as devices with their models (`--blackbox y`), which kpex would otherwise replace by the extracted capacitance of their plates.
- It reduces the full-RC netlist with TICER (`KPEX_REDUCE`, default `ticer`), which leaves far fewer elements and a faster simulation, and ngspice with `klu` can lose the operating point of an unreduced netlist (resistors below 1 mOhm).
- It ties the substrate port `sub!` of the 2.5D netlist to `PEX_SUB_NET` (default `VSS`, `sak-pex.sh -g`), as Magic ties the substrate to `VSS`, so the netlist keeps the pins of `<CELL>_pex.sym`.

With the PEX instance swapped in, `inverter_tb_ac_ol` on `inverter` reads a DC gain of 31.46 dB and a UGB of 106.2 MHz from the kpex full-RC netlist, against 31.34 dB and 106.5 MHz from the Magic one.

**Magic PEX** uses `sak-pex.sh`, which extracts the parasitics with Magic (C-decoupled, C-coupled, or full-RC):

```sh
make magic-pex
make magic-pex CELL=inverter_top
make magic-pex CELL=inverter_top EXT_MODE=3
```

In every `EXT_MODE`, `magic-pex` leaves each parasitic capacitor below `CTHRESH` (`sak-pex.sh -c`, in fF, default `0.01` = 10 aF) out of the netlist. `CTHRESH=0.001` keeps every capacitor Magic can resolve, since it writes smaller ones as `0`, and a larger value gives a smaller netlist, for example `make magic-pex CTHRESH=0.1`.

For full-RC extraction (`EXT_MODE=3`), `magic-pex` additionally exposes the three `extresist` tuning parameters of `sak-pex.sh`. They are ignored in `EXT_MODE=1`/`2`.

A full-RC extraction models every wire as a resistor network, and most of those wires are so short that their resistance does not matter. The three parameters are the filters Magic applies to keep only the part of the network that is worth having. They run in this order:

1. **`THRESHOLD`** (`-t`, in mOhm, default `10000` = 10 Ohm) decides **which nets are extracted at all**. Before doing any real work, Magic makes a quick end-to-end resistance guess for every net. The guess is deliberately pessimistic, it is an absolute worst case. Nets that stay below `THRESHOLD` even in that worst case cannot matter, so they are treated as ideal wires and skipped. This is the cheap first pass that removes the many short, low-resistance nets.
2. **`MINDELAY`** (`-y`, in ps, default `1`) decides **which of the extracted nets are kept**. Because the guess above overestimates, Magic re-checks each net once it has been properly extracted and discards its resistor network again if the RC delay it adds stays below `MINDELAY`. Setting `MINDELAY=0` switches the delay criterion off and applies `THRESHOLD` a second time instead, now against the accurately extracted resistance rather than the initial guess.
3. **`MINRES`** (`-r`, in mOhm, default `1000` = 1 Ohm) decides **how detailed the kept networks are**. Inside a net, neighbouring resistors below `MINRES` are merged as far as possible, which shrinks the network without changing its overall resistance much.

In short: `THRESHOLD` and `MINDELAY` control *how many* nets carry parasitic resistance, `MINRES` controls *how finely* each of them is modelled. Raising all three gives a smaller netlist that simulates faster with less detail, lowering them gives a more accurate but considerably larger one.

```sh
make magic-pex CELL=inverter_top EXT_MODE=3 THRESHOLD=5000 MINRES=500 MINDELAY=2
```


### Verify with KLayout

**Verify a single cell** by running DRC, LVS, and PEX in sequence:

```sh
make klayout-verify
make klayout-verify CELL=inverter
```

**Verify all cells** (`inverter`, `inverter_top`):

```sh
make klayout-verify-all
```


### Verify with Magic

**Verify a single cell** by running LVS and PEX in sequence. The Magic DRC stays out of this target for now (see [Design Rule Check (DRC)](#design-rule-check-drc)), `make magic-drc` runs it:

```sh
make magic-verify
make magic-verify CELL=inverter
```

**Verify all cells** (`inverter`, `inverter_top`):

```sh
make magic-verify-all
```


### Via Redundancy and Current Density

**Via redundancy** (`sak-via-redundancy.py`) reports the single cuts whose failure opens a net of a cell, each with a room test for a second cut, see [Via Redundancy and Current Density](../../README.md#via-redundancy-and-current-density) in the top-level README. It is a report and never stops a flow. The report and the marker database go to `verification/via_redundancy/`:

```sh
make check-via-redundancy
make check-via-redundancy CELL=inverter
```

**Current view** writes `final/current/inverter_top.yaml`, the average current into each pin, from the operating point of [`inverter_top_tb_current.sch`](testbenches/xschem/inverter_top_tb_current.sch) at the worst case of the current limits: fast MOS at 1.65 V and 105 C, with every input at `VDD/2`, where each inverter draws its highest cross current. The chip's current budget reads it. The view records a digest of `layout/inverter_top.gds`, so the chip check refuses it once the layout changes. `CELL=<cellname>` writes the view of another cell from its testbench `<cellname>_tb_current.sch`:

```sh
make current-view
```

**Current density** (`sak-current-density.py check -v`) checks the macro against the limits of the process from its current view. A net whose current is below what one contact carries passes, and a net whose whole current fits through its narrowest wire and through every single cut passes the screen. Any other net stays unresolved, since solving it needs the current of every transistor, so its wiring is not checked, which a warning at the top of the report says. The report and the marker database go to `verification/current_density/`:

```sh
make check-current-density
make check-current-density CELL=<cellname>
```


### Verify, Build and Simulate All

Runs the full flow in sequence: the layouts from their KLayout scripts, KLayout verification, gdscheck DRC, Magic verification, top-level build deliverables, simulations, and the via redundancy, current view and current density (`klayout-script-all`, `klayout-verify-all`, `gdscheck-drc-all`, `magic-verify-all`, `build-top`, `sim-all`, `check-via-redundancy`, `current-view`, `check-current-density`):

```sh
make all
```

The layout scripts run first, so every later step sees what they write, and they cannot move into `build-top`, which comes after the verification. With `LAYOUT_SOURCE=manual` they leave a hand-drawn layout as it is. Verification comes next because DRC/LVS/PEX produce the fresh, pin-reordered PEX netlists from the current layout. The build follows, since the Verilog stub reads its pins from a PEX netlist. The simulations run **last**, so the `inverter_top` testbench includes the PEX netlist produced by this run, not by a previous one.


### Clean

`make clean` deletes all generated files and folders. The sources stay untouched: the schematics, symbols and testbenches, the layout in `layout/`, the scripts, the CACE configuration and templates, the Chipify datasheets, templates and settings, and `render/blender/`. Deleted are:

- `final/` (GDS, LEF, Liberty, Verilog stub and current view deliverables)
- `netlist/` (schematic, layout and PEX netlists)
- `render/img/` (the layout renders)
- `verification/drc/`, `verification/lvs/`, `verification/via_redundancy/` and `verification/current_density/` (DRC, LVS, via redundancy and current density reports)
- `schematic/xschem/simulations/`, `testbenches/xschem/simulations/` and the `plot_simulations/` outputs (`data/`, `figures/`, `__pycache__/`)
- the CACE outputs under `verification/cace/` (`_runs/`, `_docs/`, `netlist/`, `results/`, `templates/simulations/`)
- the Chipify outputs in `verification/chipify/out/`

Every target recreates the folders it writes to, so a clean rebuild is:

```sh
make clean
make all
```

> [!WARNING]
> Most of these outputs are committed in this repository, so `make clean` leaves a large deletion set in `git status`. Run `git restore .` to get them back if you did not mean to remove them.

> [!NOTE]
> All four Xschem testbenches `.include` a Magic PEX netlist from `netlist/pex/`, and `make verilog` reads its pin list from one as well. Directly after `make clean`, run `make magic-pex` (or the full `make all`) once before `make sim-xschem`, `make sim-all` or `make build-top`, otherwise the include fails.


## Start a New Analog Macro from This Template

The inverter is meant to be the starting point for a new analog macro. It already carries the full analog flow: Xschem schematic and symbol, four testbenches, the KLayout layout, DRC, LVS and PEX, the LEF, Liberty and Verilog stub export, CACE characterization, the Chipify corner and mismatch sweeps, and the plotting scripts. `make macro FROM=inverter NAME=<name>` in [`macros/`](../) copies and renames it, including the cells inside the GDS files and the `.klib` library map. See [Start a New Macro from an Existing One](../README.md#start-a-new-macro-from-an-existing-one) for what the target does, what is left to do afterwards, and where to register the macro at the chip top-level.
