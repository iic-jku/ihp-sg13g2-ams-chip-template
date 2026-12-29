# Repository conventions

Guidance for coding agents and contributors working in this repo (a Makefile-driven analog mixed-signal chip on the ihp-sg13g2 Open-PDK).

This repo is the ihp-sg13g2 AMS template or a chip started from it. Items marked (template) describe the shipped example content (the `counter` and `inverter` macros, the logos), which a derived chip renames, replaces or removes. `README.md` documents every top-level target, and `macros/README.md` and each `macros/<name>/README.md` document the macro targets.

## Repository layout

- `Makefile`: the chip flow. `make` alone runs `make help`, which lists every target from its `## ` comment and explains the variables (`CELL`, `EXT_MODE`, `DRC_LEVEL`, `TB`, `SCRIPT`, `VERSION` and more).
- `rtl/chip_top.sv` (pad ring) and `rtl/chip_core.sv` (macro instances and glue logic).
- `flow/librelane/`: `config.yaml`, `chip_top.sdc` and `pdn_cfg.tcl` of the chip LibreLane run, and `plugins/librelane_plugin_chip_finish.py` with the steps `ChipFinish.Logo` and `ChipFinish.Fill`, which write `chip_top_logo_fill.gds` next to the unfilled `chip_top.gds`, with the `chip_top` top cell merged into its top cell, where the top-level LVS compares the pin names. `flow/artistic` is a git submodule (ArtistIC logo tool), fetched by `make init-submodules`.
- `flow/current_density/chip_top.yaml`: the current budget of `check-current-density` (black boxes, the macros' current views, the loads with the source of each number).
- `flow/lvs/`: `config.yaml` with the inputs and the reference fixes of the top-level LVS, read by `scripts/lvs_top.py`, and `netgen_setup.tcl` with the Netgen lines of `magic-lvs`.
- `macros/<name>/`: one hard macro per folder with its own `Makefile` (`help`, `all`, `clean`, PDK guard) and `README.md`. The chip reads the committed views in `macros/<name>/final/`.
- `macros/counter/` (template, digital): `rtl/`, `flow/librelane/`, `flow/eqy/`, `fpga/`, `testbenches/{verilog,cocotb,xschem}/`, hardened with LibreLane.
- `macros/inverter/` (template, analog): `schematic/xschem/`, `layout/`, `scripts/layout/` (the layout scripts), `testbenches/xschem/`, `verification/cace/`, `verification/chipify/`, verified with KLayout and Magic. `verification/chipify/templates/` holds copies of `inverter_tb_ac_ol`, `inverter_tb_dc_vout` and `inverter_tb_tran` with Jinja placeholders for Chipify, so carry a change of one of these testbenches into its copy.
- `macros/Makefile`: one job, `make macro FROM=<macro> NAME=<name>` starts a new macro as a renamed copy of an existing one.
- `ip/`: bondpad `sg13g2_ip__bondpad_70x70`, RF pad `sg13g2_ip__rfpad_70x70` and the logos `sg13g2_ip__jku`, `sg13g2_ip__jku_names` and `sg13g2_ip__template_name` (template), each with a `Makefile`.
- `schematic/xschem/`, `testbenches/xschem/`, `testbenches/cocotb/`: chip schematic, symbols and testbenches. Every folder holding schematics has its own `xschemrc`, see "Xschem Configuration" in `README.md`. The Chipify templates in `macros/inverter/verification/chipify/templates/` use the one of the folder above, where Chipify starts Xschem.
- `layout/`, `netlist/`, `verification/`, `render/img/`: build outputs, committed. `packaging/` holds `config.yaml` and `scripts/run_bondplan.py` for `make bondplan` plus their committed outputs. `release/v.<VERSION>/` holds published versions.
- `doc/`: hand-maintained `specifications.md`, `pinout.md` and `floorplan.md` plus tool and PDK notes. A number changed in `flow/librelane/config.yaml`, `rtl/` or `packaging/config.yaml` is mirrored there, and a moved macro or a changed pad list also in the PREP-IC project `doc/prep-ic/chip_top.json`.
<!-- template-only -->
- `tutorial/` (template): the Quarto tutorial, `make -C tutorial` renders it locally. Its `fig-pdf` step converts the figure SVGs first, since the standalone Windows `rsvg-convert` ignores `-o` when Quarto passes `-a`, and Quarto then reuses `<name>.pdf` next to `<name>.svg`. CI converts them with its own librsvg. A PDF tracked next to its SVG is used as it is, in CI as well: the draw.io exports, whose SVGs lose their labels in the conversion, and the drawings `fig/counter_top/counter_rtl.pdf` and `fig/chip_top/chip_core_rtl.pdf`, whose SVGs lose their wires in the Windows `rsvg-convert`. After a change of `counter.sv`, run `make -C macros/counter render-rtl CELL=counter` and move `render/img/counter_rtl.svg` of the macro to `tutorial/fig/counter_top/`. After a change of `chip_core.sv`, of the pad counts in `chip_top.sv` or of the ports of a macro, run `make render-rtl CELL=chip_core` and copy `render/img/chip_core_rtl.svg` to `tutorial/fig/chip_top/`. Convert the new SVG there with a Linux `rsvg-convert -f pdf`.
<!-- /template-only -->

## Environment and PDK

- Run every target inside the IIC-OSIC-TOOLS container, tag `2026.12` or later (`check-via-redundancy` and `check-current-density` need its SAK scripts). CI uses `hpretl/iic-osic-tools:latest`.
- The PDK is `ihp-sg13g2`, which is also the PDK a fresh container starts on.
- `sak-pdk ihp-sg13g2` selects it for the current shell only. `.designinit` exports the same variables (`PDK`, `PDKPATH`, `STD_CELL_LIBRARY`, `SPICE_USERINIT_DIR`, `KLAYOUT_PATH`), and copied into the container's `designs/` folder it selects the PDK at every start. In a shell that does not keep state between commands, select the PDK in the same command line as `make`.
- PDK guard: the top-level, `macros/`, macro and IP Makefiles compare `$PDK` with `REQUIRED_PDK` (default `ihp-sg13g2`) when parsed and stop with an error that names the `sak-pdk` call to run. Exempt goals are `help` and `clean` (`macros/Makefile`: `help` only), plus `clean-all` at the top level, `run-summary` at the top level and in the counter, and `render-rtl` in the counter. Fix the PDK instead of passing `REQUIRED_PDK=`: a wrong PDK runs the wrong rule decks, LEFs and cells, and the results still look valid.
<!-- template-only -->
- `project` is exempt from the PDK guard as well, since it only renames and deletes files of the template.
<!-- /template-only -->
- `open`, `sim-view-cocotb`, `sim-view-chipify`, `librelane-openroad` and `librelane-klayout` open a GUI and block until it closes, so they need the container desktop. `sim-view-xschem` opens windows only when a display is available, headless it just writes the figures.

## Build, simulate, verify

```sh
make help                          # targets and variables
make all                           # build-all, lint-verilog, lec, check-macro-xor, minimum KLayout and regular gdscheck DRC of chip_top_logo_fill, via redundancy, current density, top-level LVS, sim-all, bondplan
make build-all                     # submodules, bondpad, RF pad, logos, macros, build-top
make build-top                     # librelane-nodrc with logo and fill, copy reports, manifest, copy both GDS/netlists/render, render-gds, run-summary
make add-logo-fill FILLER=gdsfill  # redo only logo and fill on the last LibreLane run (FILLER: klayout, magic or gdsfill)
make lint-verilog                  # Verilator lint of the chip RTL against the IO cells, the SRAM model and the macro stubs
make render-rtl CELL=<cell>        # schematic of the chip RTL (chip_top or chip_core) in render/img/, not part of make all
make -C macros/<name> render-netlist  # drawing of the schematic (inverter) or gate-level (counter) netlist in render/img/, not part of make all
make lec                           # EQY proof of the chip netlist against the RTL (macros, SRAM, IO cells as black boxes)
make sim-rtl-cocotb                # chip RTL simulation (cocotb on Icarus Verilog)
make sim-all                       # RTL and gate-level cocotb, gate-level power, gate-level Xschem/ngspice
make sim-gl-power-cocotb           # OpenSTA power of the chip from the gate-level cocotb waveform
make klayout-drc-regular           # full KLayout DRC of layout/chip_top_logo_fill.gds.gz
make klayout-lvs CELL=<cell>       # top-level KLayout LVS of layout/<cell>.gds.gz (chip_top or chip_top_logo_fill)
make magic-lvs CELL=<cell>         # the same with Magic + Netgen
make klayout-verify CELL=<cell>    # KLayout DRC, LVS and PEX of layout/<cell>.gds.gz
make magic-verify CELL=<cell>      # Magic/Netgen LVS and Magic PEX, its DRC is commented out
make gdscheck-drc CELL=<cell>      # gdscheck DRC of layout/<cell>.gds.gz
make check-macro-xor               # XOR of each macro and IP block in the chip GDS against its own GDS
make check-via-redundancy          # single cuts that open a net in the chip's wiring, a report that never fails
make check-current-density         # DC current of every wire and cut against the PDK limits, from the current budget
make regression                    # the CI smoke test
make -C macros/counter lint-verilog-all     # Verilator lint (template macro)
make -C macros/counter sim-rtl-verilog      # Icarus Verilog testbench
make -C macros/counter sim-rtl-cocotb       # cocotb testbench
make -C macros/counter sim-rtl-xschem       # the RTL in an Xschem testbench (ngspice d_cosim with Icarus Verilog, SIM=verilator for Verilator)
make -C macros/counter lec                  # prove the final netlist equivalent to the RTL (EQY)
make -C macros/counter sim-gl-power-cocotb  # OpenSTA power of the final netlist from the gate-level cocotb waveform
make -C macros/counter all                  # lint, FPGA build, LibreLane, LEC, Magic PEX, simulations
make -C macros/inverter sim-xschem TB=<tb>  # one Xschem testbench in batch mode (template macro)
make -C macros/inverter sim-chipify         # Chipify corner and mismatch sweeps, fails on a missed limit (template macro)
make -C macros/inverter all                 # KLayout DRC/LVS/PEX, gdscheck DRC, Magic LVS/PEX, LEF/LIB/Verilog stub, simulations, CACE, Chipify
```

- Start with the narrowest target: lint and RTL simulation before any LibreLane run. CI allows `make regression` up to 360 minutes.
- `make all` and the `build-*` and `copy-*` targets overwrite committed outputs. Check `git status` afterwards and commit outputs only when they belong to the change.
- The Xschem targets netlist in batch mode and run `ngspice -b`, so `plot` commands in a testbench `.control` block do nothing. Testbenches write results with `wrdata` to `testbenches/xschem/plot_simulations/data/`, and `sim-view-xschem` plots them.
- The top-level `sim-gl-xschem` includes `macros/counter/netlist/xspice/counter_top.xspice` (template), which `clean-all` deletes. Run `make build-counter` before it.
- `klayout-pex` runs the 2.5D engine of `kpex` through `sak-pex.sh -k`, which the image ships from `2026.11` on (with kpex 0.10.0). A full-RC extraction of the small `inverter_top` takes about 2 min where Magic takes seconds, so use `magic-pex` for a quick netlist.
- `check-current-density` reads the current views `macros/<name>/final/current/<top>.yaml` (`make current-view` in the macro). A view records a digest of the macro's GDS, so after a layout change the chip check stops on it as stale until the macro's `current-view` runs again. A macro checked on its own runs only the floor and the screen, since the currents of its devices are not known, so a net that needs a solve stays unresolved there.
- `build-top` runs `librelane-nodrc` on purpose: the flow's KLayout DRC trips on IHP's `metal1_pin_offgrid` rule on the pad ring (IHP-Open-PDK#683). The flow also leaves out its density check, since its own GDS carries no fill. Run DRC separately with `magic-drc`, `klayout-drc-minimum`, `klayout-drc-regular` or the matching `gdscheck-drc-*` targets. `DRC_JOBS=<n>` caps the KLayout processes and sets the gdscheck threads (default 4 and every CPU). More than 4 only pays off for the full chip on a server.
- KLayout is the sign-off DRC. `magic-drc` flattens the IO and SRAM subcells the PDK lists (`sak-drc.sh -p`), since Magic flags them read hierarchically. Magic flags IHP's own cells (`NBL.d` at the nBuLay ring of the `pmos` guard ring PCell, IHP-Open-PDK#1341, and `Cnt.c` in the SRAM) and takes about a day on the chip, so the flows leave the Magic DRC out: its lines are commented out in `magic-verify`, in the IP `all` and in `make all`. Fix such a report upstream, not with make's `-` prefix in a flow. Keep `-f` patterns for Magic away from the top cell: `sak-drc.sh` refuses one that matches it, because Magic would check an empty cell.
- At the top level, `klayout-lvs` and `magic-lvs` are the top-level LVS: `scripts/lvs_top.py` builds the reference netlist from the netlists in `flow/lvs/config.yaml`, `sak-lvs.sh -k` gives the KLayout verdict with `-J` for the `join` nets (`lvs_top.py sak-args`), since the deck's own verdict also fails on that port mismatch, `sak-lvs.sh -m -H` gives the Netgen verdict with the options of `config.yaml` and `flow/lvs/netgen_setup.tcl`, and `lvs_top.py check` records both in the summaries. A failing circuit turns its parents `Skipped`, so read the summary in `verification/lvs/<CELL>.<engine>.lvs/`. Change `config.yaml`, never the reference netlist, and give each new entry its reason in a comment. KLayout compares the SRAM at device level, Netgen by its pins only (`black_box`).

## Conventions

- Makefile targets carry a `## <description>` comment on the rule line (that is what `make help` prints) and a `.PHONY:` line, and no comment above the rule line: what a target does and why goes into the `README.md` of its folder. A recipe line that looks wrong without its reason (a commented-out line, a `-` that ignores an exit status) carries one short comment right above it. Section headers and a one-line description above a variable stay. Overridable variables use `?=` with a `# Override with: make <target> VAR=<value>` comment above them.
<!-- template-only -->
- In the template, such an explanation can also go into `tutorial/index.qmd`.
<!-- /template-only -->
- A new target that does not read the PDK goes into `PDK_FREE_GOALS`, every other target inherits the guard.
- Verification and simulation targets take `CELL=<cell>` (default `TOP`) to work on a subcell.
- New macro: run `make macro FROM=<macro> NAME=<name>` in `macros/` (`NAME` is a lowercase identifier), then register it in every place listed under "Register the Macro at the Chip Top-Level" in `macros/README.md`. There is no central macro list. `.gitignore` and `REUSE.toml` already cover `macros/*/`.
<!-- template-only -->
- New chip: `make project NAME=<name>` (`scripts/new_project.py`) deletes the template-only paths listed at the top of the script, deletes every block between `template-only` markers, renames `chip_top`, `chip_core` and `chip_logo` to `<name>_top`, `<name>_core` and `<name>_logo`, and then deletes itself. The markers are `<!-- template-only -->` and `<!-- /template-only -->` in Markdown, `# template-only` and `# /template-only` in the `Makefile`, YAML, TOML and `.gitignore`, each on a line of its own. Text that only makes sense in the template goes between markers, and a new template-only file or folder goes into `TEMPLATE_ONLY_PATHS` in the script.
<!-- /template-only -->
- RTL is SystemVerilog. Each file starts with the SPDX lines and a `// Description:` comment. Modules sit between `` `default_nettype none `` and `` `default_nettype wire ``, and macro RTL also has an include guard (`` `ifndef __COUNTER_TOP__ ``).
- Shared constants are `` `define `` macros in `rtl/constants.sv` of the digital macro, not a package, because Yosys 0.64 cannot parse `import pkg::*` in a module header. That file compiles first.
- Give an FSM of a digital macro a sized enum (`typedef enum logic [N:0]`) and `(* fsm_encoding = "none" *)` on its state register. Yosys otherwise may re-encode the register one-hot under its RTL name, which `make lec` cannot pair with the RTL, and an unsized enum is 32 bits wide.
- A digital macro lists its RTL files in five places: `MODULES_SYNTH` and `MODULES_SIM` in its `Makefile`, `VERILOG_FILES` in `flow/librelane/config.yaml`, `DUT_SRCS` in `fpga/dut.mk`, `sources` in `testbenches/cocotb/<TOP>_tb.py` and `read_slang` in `flow/eqy/<TOP>.eqy`. Keep them in step.
- When the ports of a digital macro change, rebuild its symbols as `macros/README.md` describes (`make symbol-rtl`, `make symbol-gl`). `symbol-check-rtl`, which runs inside `build-rtl-xschem`, and `symbol-check-gl`, which runs inside `generate-xspice`, reject pins that no longer match the RTL and the netlist. The wrapper `testbenches/cocotb/<TOP>_sdf.sv` of `sim-gl-sdf-cocotb` lists the ports too.
- Analog layout (template `inverter`): `layout/<TOP>.klay.gds` is the KLayout editing source, and `layout/<TOP>.gds` is exported from it with `File > Export Layout For Tapeout` and read by every target. Never hand-edit the exported GDS. Re-export after each layout change and rerun DRC, LVS and PEX. The KLayout scripts `scripts/layout/inverter.py` and `inverter_top.py` write the same four layout files (`make klayout-script-all`, the first step of `make all`) and overwrite a hand edit, so carry a hand edit into them, or set `LAYOUT_SOURCE ?= manual` in the macro `Makefile` for a layout drawn by hand.
- Keep the PR boundary box (`prBoundary`, layer `189/0`) around a macro top cell. `make check-boundary` checks it, and the chip build fails without it.
- `<CELL>_pex.sym` is regenerated from `<CELL>.sym` before every extraction, so edit `<CELL>.sym`. Never strip `spectre_format` from a symbol, without it the instances silently drop out of a Spectre/VACASK netlist. The exception is the `d_cosim` symbol `counter_top_rtl.sym` (template), which only Ngspice simulates.

## License headers

- Every new source file (SystemVerilog, Python, shell, Makefile, `.mk`, YAML, Tcl, SDC, workflow) starts with two lines in its own comment syntax, after the shebang if there is one: `SPDX-FileCopyrightText: <year> <holders>` and `SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1`. Copy them from a neighboring file of the same kind.
- Files that cannot carry a comment (GDS, netlists, Xschem files, figures, reports, the root Markdown files) are annotated by path in `REUSE.toml`. A new one outside the existing globs needs an entry there.
- Third-party files keep their original copyright and license (last section of `REUSE.toml`, for example the EUROPRACTICE package GDS in `packaging/layout/`). A file adapted from one adds this repo's holders to its existing copyright line, as `flow/librelane/chip_top.sdc` does.

## CI

- `.github/workflows/license-check.yml`: `reuse lint` on every push and pull request to `main`.
<!-- template-only -->
- The `project-check` job of `license-check.yml` runs `make project NAME=demo FORCE=1` on the checkout and `reuse lint` on the result, so that a change to the template that breaks the target fails in CI.
<!-- /template-only -->
- `.github/workflows/regression.yml`: `make regression` in `hpretl/iic-osic-tools:latest` with `PDK=ihp-sg13g2`, on every push to `main` and on manual dispatch. It is a tool and flow smoke test, not a sign-off: DRC is skipped in the chip LibreLane run, and `gdscheck-drc-regular` and `klayout-drc-minimum` check the chip GDS of the run instead, after `copy-gds`. The top-level LVS checks the same chip after `copy-netlist`, and the Chipify case of the inverter runs last, since Chipify 0.2.3 deletes `/dev/null` when it runs as root (iic-jku/chipify#4). Logs go to the `regression-logs` artifact.
<!-- template-only -->
- `.github/workflows/quarto-publish.yml` (template): renders `tutorial/` and publishes it to `gh-pages` on every push to `main`. It installs `tutorial/requirements.txt`, so keep that file while the workflow exists.
<!-- /template-only -->

## Do not break

- Run `make clean` or `make clean-all` only when asked. Most of what they delete is committed, and the LibreLane runs in `flow/librelane/runs/` are not tracked at all.
- Never hand-edit generated files: the top-level `layout/`, `netlist/` and `verification/`, and per macro `final/`, `netlist/` and `*_pex.sym`. Rerun the target that writes them. Leave `release/` alone, it holds published versions.
- Renaming `TOP` in `Makefile` also needs the `chip_top` file names in `REUSE.toml` and `DESIGN_NAME` in `flow/librelane/config.yaml`, which names `<DESIGN_NAME>_logo_fill.gds`. `make bondplan` passes `TOP` to `packaging/scripts/run_bondplan.py`, so never hard-code the name there.
- The `Makefile` reads `PACKAGE_NAME:` from `packaging/config.yaml` with `sed`, so keep it a plain `key: value` line.

## Writing style

These rules apply to documentation, code comments, commit messages, and pull request descriptions in this repo.

- No em-dashes, no double-hyphen dashes, and no semicolons in prose. Code is exempt. Use commas, colons, periods, or parentheses, and split long sentences instead.
- Plain, factual tone: numbers, paths, and verdicts over adjectives, no filler.
- Never hard-wrap prose at a fixed column. Put each sentence or paragraph on one line and let the editor wrap it. When editing, never reflow neighboring lines.
- Keep comments short and accurate: say what is non-obvious and why, never restate what the code already shows.
- Commits and pull requests carry no AI attribution: no `Co-Authored-By` trailers and no "generated with" lines for any coding agent.
