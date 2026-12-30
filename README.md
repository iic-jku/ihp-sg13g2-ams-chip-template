<!-- template-only -->
# An Open-Source Analog Mixed-Signal Chip Design Template & Tutorial for the ihp-sg13g2 Open-PDK

[![License: Solderpad Hardware License v2.1](https://img.shields.io/badge/License-Solderpad%20Hardware%20License%20v2.1-blue.svg)](LICENSE)
[![Quarto Publish](https://github.com/iic-jku/ihp-sg13g2-ams-chip-template/actions/workflows/quarto-publish.yml/badge.svg?branch=main)](https://github.com/iic-jku/ihp-sg13g2-ams-chip-template/actions/workflows/quarto-publish.yml)
[![Regression](https://github.com/iic-jku/ihp-sg13g2-ams-chip-template/actions/workflows/regression.yml/badge.svg?branch=main)](https://github.com/iic-jku/ihp-sg13g2-ams-chip-template/actions/workflows/regression.yml)
[![License Check](https://github.com/iic-jku/ihp-sg13g2-ams-chip-template/actions/workflows/license-check.yml/badge.svg?branch=main)](https://github.com/iic-jku/ihp-sg13g2-ams-chip-template/actions/workflows/license-check.yml)
[![Tutorial](https://img.shields.io/badge/Tutorial-online-orange?logo=quarto)](https://iic-jku.github.io/ihp-sg13g2-ams-chip-template/index.html)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.20129233.svg)](https://doi.org/10.5281/zenodo.20129233)

(c) 2026 Simon Dorrer and Harald Pretl

Institute for Integrated Circuits and Quantum Computing, Johannes Kepler University (JKU), Linz, Austria

<!-- /template-only -->
> [!IMPORTANT]
> This repository requires the [IIC-OSIC-TOOLS](https://github.com/iic-jku/IIC-OSIC-TOOLS) container with tag `2026.12` or later.


<!-- template-only -->
<p align="center">
  <a href="render/img/chip_top_black.png">
    <img src="render/img/chip_top_black.png" alt="Chip render of the ihp-sg13g2 analog mixed-signal template chip (1.6 mm x 1.6 mm)" width=70%>
  </a>
  <br>
  <em>Chip render of the ihp-sg13g2 analog mixed-signal template chip (1.6 mm x 1.6 mm).</em>
</p>

<p align="center">
  <a href="render/img/chip_top_black_TM2.png">
    <img src="render/img/chip_top_black_TM2.png" alt="Render of the TopMetal2 AMS Chip logo, generated with the tool ArtistIC" width=70%>
  </a>
  <br>
  <em>Render of the TopMetal2 AMS Chip logo, generated with the tool ArtistIC.</em>
</p>


## Overview

Developing high-performance open-source silicon requires both the availability of tapeout-ready open-PDKs and robust, user-friendly EDA flows. While digital RTL-to-GDS flows offer an easy entry with documentation and examples, analog mixed-signal (AMS) design still suffers from a steep learning curve and the lack of examples and instructions. This repository provides a comprehensive template and tutorial for AMS chip design using the ihp-sg13g2 Open-PDK, guiding the designer from initial system-level specifications to the tapeout-ready chip.

This Makefile-driven repository simulates, builds, and fully verifies (DRC, LVS, PEX) a complete analog mixed-signal chip for the ihp-sg13g2 Open-PDK, including padframe generation, top-level assembly and bondplan generation. The flow uses:

- [**LibreLane**](https://github.com/librelane/librelane) for digital macro hardening, padframe generation, top-level assembly, filler and logo insertion
- [**Xschem**](https://github.com/StefanSchippers/xschem) for schematic entry
- [**Ngspice**](https://github.com/danchitnis/ngspice-sf-mirror), [**VACASK**](https://codeberg.org/arpadbuermen/VACASK), [**CACE**](https://github.com/fossi-foundation/cace) and [**Chipify**](https://github.com/iic-jku/chipify) for analog simulation
- [**KLayout**](https://github.com/KLayout/klayout) for viewing and routing of the layout
- [**Magic**](https://github.com/rtimothyedwards/magic) + [**Netgen**](https://github.com/rtimothyedwards/netgen) and [**KLayout**](https://github.com/KLayout/klayout) for DRC, LVS and PEX verification
- [**gdscheck**](https://github.com/aesc-silicon/gdscheck) as a third, standalone DRC engine with its own rule decks
- **SystemVerilog**, [**Verilator**](https://github.com/verilator/verilator), [**iverilog**](https://github.com/steveicarus/iverilog), [**cocotb**](https://github.com/cocotb/cocotb), [**GTKWave**](https://github.com/gtkwave/gtkwave) and [**Surfer**](https://gitlab.com/surfer-project/surfer) for linting and simulation of digital macros

The repository is the starting point for your own custom silicon and provides a universal design flow solution: Just clone the repo, enter the IIC-OSIC-TOOLS container, and run `make all` to get a tapeout-ready analog mixed-signal chip. Focus on your design and do not worry about the tools and the design flow!

Furthermore, it serves as a regression test for the above-mentioned open-source tools and their dependencies using the ihp-sg13g2 Open-PDK.


## PDKs

This template is available for the following open-source PDKs:
- **ihp-sg13g2**: this repository
- **ihp-sg13cmos5l**: [ihp-sg13cmos5l-ams-chip-template](https://github.com/iic-jku/ihp-sg13cmos5l-ams-chip-template)
- **sky130A**: [sky130A-ams-chip-template](https://github.com/iic-jku/sky130A-ams-chip-template)
- **gf180mcuD**: [gf180mcuD-ams-chip-template](https://github.com/iic-jku/gf180mcuD-ams-chip-template)


## Tutorial

A step-by-step tutorial, including additional exercises, can be found [here](https://iic-jku.github.io/ihp-sg13g2-ams-chip-template/index.html).

An overview of the open-source IC design landscape is presented [here](https://ic3.ie/resources/open-source-ic-design-day).

Are you interested in an open-source RFIC flow? Check it out [here](https://github.com/iic-jku/SG13CMOS_SPARX).


## Examples

Examples based on this template are:
- [TinyWhisper](https://github.com/iic-jku/TinyWhisper): An Open-Source Fully-Integrated Multi-Mode Short-Wave Transmitter for Amateur Radio Applications in 130-nm CMOS
- [SPARX](https://github.com/iic-jku/SG13CMOS_SPARX): An Open-Source, Automated, Programmatically Generated, Frequency-Scalable Six-Port Receiver in 130-nm CMOS
- [Multi-Project Chip](https://github.com/iic-jku/gf180mcu-jku-projects) for the wafer.space gf180mcuD MPW run


<!-- /template-only -->
## Chip Documentation

A designer-oriented description of this chip can be found in [doc/](doc/):

- **[doc/specifications.md](doc/specifications.md)**: top-level specifications (technology, supplies, clock, macro inventory, functional behaviour).
- **[doc/pinout.md](doc/pinout.md)**: full 32-pad bondpad table per side, with the `chip_top` port and the role each pad carries inside `chip_core`.
- **[doc/floorplan.md](doc/floorplan.md)**: die / core geometry, hard-macro placement coordinates, PDN strategy and the floorplan diagram.


## Directory Structure

<details>
<summary>Show Directory Structure</summary>

```text
📁 ihp-sg13g2-ams-chip-template/
├─ 📁 .github/
│  └─ 📁 workflows/
│     ├─ license-check.yml
│     ├─ quarto-publish.yml
│     └─ regression.yml
├─ 📁 doc/
│  ├─ 📁 ihp-sg13g2-Open-PDK/
│  ├─ 📁 ihp-structure-proposals/
│  ├─ 📁 klayout/
│  ├─ 📁 librelane/
│  ├─ 📁 prep-ic/
│  ├─ 📁 sizing/
│  ├─ 📁 verilog/
│  ├─ floorplan.md
│  ├─ pinout.md
│  ├─ README.md
│  └─ specifications.md
├─ 📁 flow/
│  ├─ 📁 artistic/
│  ├─ 📁 current_density/
│  │  └─ chip_top.yaml
│  ├─ 📁 eqy/
│  │  └─ chip_top.eqy
│  ├─ 📁 librelane/
│  │  ├─ 📁 plugins/
│  │  │  └─ librelane_plugin_chip_finish.py
│  │  ├─ chip_top.sdc
│  │  ├─ config.yaml
│  │  └─ pdn_cfg.tcl
│  ├─ 📁 logo/
│  │  ├─ chip_logo_mono.png
│  │  └─ chip_logo_mono_original.png
│  └─ 📁 lvs/
│     ├─ config.yaml
│     └─ netgen_setup.tcl
├─ 📁 ip/
│  ├─ 📁 sg13g2_ip__bondpad_70x70/
│  │  ├─ 📁 final/
│  │  ├─ 📁 script/
│  │  ├─ 📁 verification/
│  │  ├─ Makefile
│  │  └─ README.md
│  ├─ 📁 sg13g2_ip__rfpad_70x70/
│  │  ├─ 📁 final/
│  │  ├─ 📁 netlist/
│  │  ├─ 📁 schematic/
│  │  ├─ 📁 script/
│  │  ├─ 📁 verification/
│  │  ├─ Makefile
│  │  └─ README.md
│  ├─ 📁 sg13g2_ip__jku/
│  │  ├─ 📁 final/
│  │  ├─ 📁 logo/
│  │  ├─ 📁 script/
│  │  ├─ 📁 verification/
│  │  ├─ Makefile
│  │  └─ README.md
│  ├─ 📁 sg13g2_ip__jku_names/
│  │  ├─ 📁 final/
│  │  ├─ 📁 logo/
│  │  ├─ 📁 script/
│  │  ├─ 📁 verification/
│  │  ├─ Makefile
│  │  └─ README.md
│  └─ 📁 sg13g2_ip__template_name/
│     ├─ 📁 final/
│     ├─ 📁 logo/
│     ├─ 📁 script/
│     ├─ 📁 verification/
│     ├─ Makefile
│     └─ README.md
├─ 📁 layout/
│  ├─ chip_top.gds.gz
│  └─ chip_top_logo_fill.gds.gz
├─ 📁 LICENSES/
│  ├─ Apache-2.0.txt
│  ├─ LicenseRef-EUROPRACTICE.txt
│  ├─ MIT.txt
│  └─ SHL-2.1.txt
├─ 📁 macros/
│  ├─ 📁 counter/
│  │  ├─ 📁 final/
│  │  ├─ 📁 flow/
│  │  ├─ 📁 fpga/
│  │  ├─ 📁 netlist/
│  │  ├─ 📁 render/
│  │  ├─ 📁 rtl/
│  │  ├─ 📁 schematic/
│  │  ├─ 📁 scripts/
│  │  ├─ 📁 testbenches/
│  │  ├─ 📁 verification/
│  │  ├─ Makefile
│  │  └─ README.md
│  ├─ 📁 inverter/
│  │  ├─ 📁 final/
│  │  ├─ 📁 layout/
│  │  ├─ 📁 netlist/
│  │  ├─ 📁 render/
│  │  ├─ 📁 schematic/
│  │  ├─ 📁 scripts/
│  │  ├─ 📁 testbenches/
│  │  ├─ 📁 verification/
│  │  ├─ Makefile
│  │  └─ README.md
│  ├─ 📁 scripts/
│  ├─ Makefile
│  └─ README.md
├─ 📁 netlist/
│  ├─ 📁 layout/
│  ├─ 📁 nl/
│  ├─ 📁 pex/
│  ├─ 📁 pnl/
│  ├─ 📁 schematic/
│  ├─ 📁 sdc/
│  ├─ 📁 spef/
│  └─ 📁 spice/
├─ 📁 packaging/
│  ├─ 📁 layout/
│  │  ├─ chip_top_bondplan.gds
│  │  ├─ chip_top_logo_TM2.gds.gz
│  │  ├─ EP_PACKAGES_08022018.gds
│  │  └─ OP_QFN32_A4_FIT.gds
│  ├─ 📁 render/
│  │  └─ chip_top_bondplan_{white,black}.{png,svg}
│  ├─ 📁 scripts/
│  │  └─ run_bondplan.py
│  ├─ config.yaml
│  ├─ README.md
│  └─ result.md
├─ 📁 release/
│  └─ 📁 v.1.0.0/
│     ├─ 📁 gds/
│     ├─ 📁 img/
│     └─ 📁 netlist/
├─ 📁 render/
│  ├─ 📁 blender/
│  └─ 📁 img/
├─ 📁 rtl/
│  ├─ chip_core.sv
│  ├─ chip_top.sv
│  └─ lint_waivers.vlt
├─ 📁 schematic/
│  └─ 📁 xschem/
│     ├─ chip_top.sch
│     ├─ chip_top.sym
│     ├─ chip_top_pex.sym
│     └─ xschemrc
├─ 📁 scripts/
│  ├─ 📁 tests/
│  ├─ check_pex_ports.py
│  ├─ check_top_ports.py
│  ├─ lvs_top.py
│  ├─ new_project.py
│  ├─ prune_pex_symbol.py
│  └─ sim_gl_power.tcl
├─ 📁 testbenches/
│  ├─ 📁 cocotb/
│  │  ├─ chip_top_tb.gtkw
│  │  ├─ chip_top_tb.py
│  │  └─ chip_top_tb.surf.ron
│  └─ 📁 xschem/
│     ├─ 📁 plot_simulations/
│     │  ├─ 📁 data/
│     │  ├─ 📁 figures/
│     │  ├─ ngspice2python.py
│     │  └─ plot_chip_top.py
│     ├─ chip_top_tb_tran.sch
│     └─ xschemrc
├─ 📁 tutorial/
│  ├─ 📁 fig/
│  ├─ _quarto.yml
│  ├─ index.qmd
│  ├─ Makefile
│  └─ requirements.txt
├─ 📁 verification/
│  ├─ 📁 current_density/
│  ├─ 📁 drc/
│  ├─ 📁 lvs/
│  ├─ 📁 via_redundancy/
│  └─ 📁 reports/
│     ├─ antenna_summary.rpt
│     ├─ antenna_violations.rpt
│     ├─ irdrop.rpt
│     ├─ lvs.netgen.rpt
│     ├─ manifest.txt
│     ├─ manufacturability.rpt
│     ├─ metrics.csv
│     ├─ metrics.json
│     ├─ run_summary.txt
│     ├─ sim_gl_power_cocotb.rpt
│     ├─ stapostpnr_*.rpt
│     ├─ stat.rpt
│     ├─ yosys_post_dff.rpt
│     ├─ yosys_pre_techmap.rpt
│     └─ yosys_synth_check.rpt
├─ AGENTS.md
├─ CITATION.cff
├─ LICENSE
├─ Makefile
├─ README.md
└─ REUSE.toml
```

</details>


## Xschem Configuration

Xschem reads exactly one `xschemrc` at start-up, and that file decides which symbol libraries are visible and where netlists and simulation output are written. This repository ships one per folder that holds schematics, except the Chipify templates, which use the one of the Chipify folder, where Chipify starts Xschem:

| `xschemrc` | Belongs to |
| --- | --- |
| [`schematic/xschem/xschemrc`](schematic/xschem/xschemrc) | chip top-level schematics |
| [`testbenches/xschem/xschemrc`](testbenches/xschem/xschemrc) | chip top-level testbenches |
| [`ip/sg13g2_ip__rfpad_70x70/schematic/xschem/xschemrc`](ip/sg13g2_ip__rfpad_70x70/schematic/xschem/xschemrc) | RF pad schematic |
| [`macros/inverter/schematic/xschem/xschemrc`](macros/inverter/schematic/xschem/xschemrc) | inverter schematics |
| [`macros/inverter/testbenches/xschem/xschemrc`](macros/inverter/testbenches/xschem/xschemrc) | inverter testbenches |
| [`macros/inverter/verification/cace/templates/xschemrc`](macros/inverter/verification/cace/templates/xschemrc) | CACE testbench templates |
| [`macros/inverter/verification/chipify/xschemrc`](macros/inverter/verification/chipify/xschemrc) | Chipify testbench templates |
| [`macros/counter/schematic/xschem/xschemrc`](macros/counter/schematic/xschem/xschemrc) | counter schematics |
| [`macros/counter/testbenches/xschem/xschemrc`](macros/counter/testbenches/xschem/xschemrc) | counter testbenches |


### What Every File Does

All of them run the same four steps, in this order (the one of Chipify through the file it sources):

1. **Pick the PDK.** `PDK_ROOT` is probed in the usual install locations if the environment does not set it, and `PDK` falls back to `ihp-sg13g2`. The container already exports `PDK_ROOT`, and [`.designinit`](.designinit) exports `PDK`, so this step is only a safety net for an Xschem started outside that environment.
2. **Source the PDK `xschemrc`.** `$PDK_ROOT/$PDK/libs.tech/xschem/xschemrc` brings in the IHP device symbols, the ngspice model paths and the IHP menu. It is guarded by `[info exists PDK]` so it is read once even when several project files are chained.
3. **Add the project library paths.** `append_xschem_library_path_unique` appends a folder to `XSCHEM_LIBRARY_PATH` only if it is not already there, so the same folder never appears twice no matter how the files are chained. [`testbenches/xschem/xschemrc`](testbenches/xschem/xschemrc) adds none of its own and gets its paths from the file it sources.
4. **Pin the netlist directory.** `pin_netlist_dir` decides where `xschem netlist` and the simulators write.

Both helper procedures are defined behind an `[info commands ...]` guard, so sourcing one file from another is harmless and the order does not matter.


### How the Files Are Chained

The chip top-level pulls in everything below it:

```text
testbenches/xschem/xschemrc
└─ source schematic/xschem/xschemrc
   ├─ source macros/inverter/schematic/xschem/xschemrc
   └─ source macros/counter/schematic/xschem/xschemrc

macros/inverter/verification/cace/templates/xschemrc
└─ source macros/inverter/schematic/xschem/xschemrc

macros/inverter/verification/chipify/xschemrc
└─ source macros/inverter/schematic/xschem/xschemrc
```

Each schematic folder puts itself and its sibling testbenches folder on the library path, and each testbenches folder does the reverse. The chip top-level therefore sees all six schematic and testbench folders, which is what lets `chip_top.sch` instantiate `inverter_top.sym` and `counter_top.sym`, and what lets you open a macro testbench from a chip top-level session. The macro files do not source each other, so a macro can be opened and simulated on its own without the top level being present.


### Where Netlists and Simulation Output Go

`pin_netlist_dir` maps the folder of the schematic being netlisted to a `simulations/` folder:

| Schematic lives in | `netlist_dir` |
| --- | --- |
| `<x>/testbenches/xschem` | `<x>/testbenches/xschem/simulations` |
| `<x>/schematic/xschem` | `<x>/testbenches/xschem/simulations` |
| `.../cace/templates` | `.../cace/templates/simulations` |
| anywhere else (a PDK example) | left at the value the `xschemrc` pinned |

It runs twice: once while the `xschemrc` is read, using that file's own folder, and again through Xschem's `load_file_postprocess` hook for every schematic that is opened afterwards. The second call is the important one. Because the chip top-level puts the macro folders on the library path, a macro testbench can be opened from a chip top-level session, and without the hook its netlist would land in `testbenches/xschem/simulations/`. Its relative includes such as `.include ../../../netlist/pex/inverter_magic_pex_3.spice` are resolved by ngspice relative to the netlist file, so they would then point at the wrong tree and the simulation would abort. With the hook, the netlist always lands next to its own schematic and the includes resolve. The hook acts only on a schematic loaded at the top of the hierarchy (`xschem get currsch` is 0), so descending into a macro, by hand or through `save_params` when a testbench writes its `.save` file, keeps the `netlist_dir` of the testbench.

A `set netlist_dir` passed on the Xschem command line still wins, because `--command` runs after the file is loaded. The LVS netlist targets rely on this to write into `netlist/schematic/` instead. The command line option `-o` wins as well, and Chipify uses it to keep its netlists in a scratch folder.

All `simulations/` folders are generated and git-ignored.


### Which File Is Used

- The Makefile targets always name one explicitly with `--rcfile`, so a target behaves the same from any working directory.
- Inside the container, [`.designinit`](.designinit) only exports the PDK variables. It does not wrap `xschem`, so a plain `xschem <file>` uses whatever the current directory provides.
- Starting Xschem from within one of the folders in the table above picks up that folder's file, which is the normal interactive case.
- `make open` starts Xschem in the file's own directory, so the same rule applies to every button of the file browser, see [Open the Design Files](#open-the-design-files).


## Makefile Structure

The whole flow is driven by Makefiles. The top-level `Makefile` builds the chip, and every component under [`macros/`](macros/) and [`ip/`](ip/) has its own `Makefile` and `README.md` following the same conventions (`make help`, `make all`, and so on). You can run each component from the top level or directly from inside its own folder. The figure below shows how the targets are connected when you run `make all` at the top level.

<p align="center">
  <a href="tutorial/fig/targets_overview/targets_overview.png">
    <img src="tutorial/fig/targets_overview/targets_overview.png" alt="Overview of the Makefile targets" width=100%>
  </a>
  <br>
  <em>Overview of the Makefile targets.</em>
</p>

Every coloured branch corresponds to one deliverable (top chip, bondpad, RF pad, logos, digital macro, analog macro, packaging). The grey targets connect `make all` to those branches or check and simulate the chip.

Solid arrows are direct `$(MAKE) <target>` calls within a single Makefile. Dashed arrows descend into a subdirectory, either as a recursive `$(MAKE) -C <dir> all` call into a sub-Makefile or as the Python bondplan flow in `packaging/`. The numbers give the execution order of `make all`: `sim-all` and `build-all`, which call further targets, sit under `make all`, the other steps form the column on the right. The vertical order inside the coloured boxes gives the execution order of each sub-Makefile.

At the top level, `make all` runs nine steps in this order:

1. `build-all` initialises the submodules and builds every component by calling its own `all` target: bondpad, RF pad, logos, digital macro, analog macro, and finally the chip assembly with `build-top` (LibreLane with logo and fill insertion, copy-back of all artifacts, the manifest, final GDS render, run summary).
2. `lint-verilog` lints the chip RTL with Verilator against the macro and logo stubs that `build-all` has just written (see [Lint the Chip RTL](#lint-the-chip-rtl)).
3. `lec` proves the chip netlist of this build equivalent to the RTL (see [Logic Equivalence Check (LEC)](#logic-equivalence-check-lec)).
4. `check-macro-xor` compares each macro and IP block in the chip GDS with the GDS it comes from (see [Check the Macros in the Chip GDS](#check-the-macros-in-the-chip-gds)).
5. `klayout-drc-minimum` and `gdscheck-drc-regular` run the DRC of the final `chip_top_logo_fill` GDS. A violation stops `make all` (see [Design Rule Check (DRC)](#design-rule-check-drc)). `klayout-drc-regular`, the sign-off deck, also runs the advisory recommended rules, which the chip fails where IHP's bondpad PCell meets its IO cells, so run it on its own before a tapeout and review its items. `magic-drc` is left out until its findings are resolved, and it takes about a day on the chip.
6. `check-via-redundancy` reports the single cuts whose failure opens a net, and `check-current-density` checks the DC current of the wires and vias against the PDK limits, which stops `make all` above a limit (see [Via Redundancy and Current Density](#via-redundancy-and-current-density)).
7. `klayout-lvs` and `magic-lvs` run the top-level LVS on the final `chip_top_logo_fill` GDS at transistor level, pad names included (see [Top-Level Layout Versus Schematic (LVS)](#top-level-layout-versus-schematic-lvs)). A mismatch stops `make all`.
8. `sim-all` runs the top-level RTL, AMS and gate-level simulations on the netlists produced by this build.
9. `bondplan` generates the bonding diagram, the bondwires, and the pin table.

Every component follows the same principle. The simulations always run last, so they use the artifacts that the same invocation has just produced.

| Makefile | `all` flow |
| --- | --- |
| [`macros/counter/`](macros/counter/) (digital) | lint -> build (FPGA and LibreLane, including the XSPICE model) -> LEC (against the RTL, with its mutant check) -> extract (PEX of the hardened GDS) -> simulate -> via redundancy, current view and current density. DRC and LVS run inside the LibreLane flow. |
| [`macros/inverter/`](macros/inverter/) (analog) | layouts (KLayout Python scripts) -> verify (DRC, LVS, PEX) -> build (LEF, LIB, Verilog stub, GDS, render) -> simulate -> via redundancy, current view and current density |
| [`ip/*`](ip/) (bondpad, RF pad, logos) | build -> verify (DRC, and LVS on the RF pad) |
| top level | build -> lint -> verify (LEC, macro XOR, DRC, via redundancy, current density) -> simulate -> package |

The following sections describe the top-level targets in detail. The macro and IP targets are documented in the `README.md` of the respective subfolder.


## Makefile Targets

### Show Available Targets

The default Make target is `help`, so running `make` prints usage and all available targets with short descriptions.

```sh
make
make help
```


### PDK Guard

Every target except `help`, `clean`, `clean-all` and `run-summary` needs the `ihp-sg13g2` PDK. A wrong `$PDK`, for example `ihp-sg13cmos5l` from the sibling CMOS5L template, silently mixes technologies: LibreLane hardens against the wrong tech LEF and standard cells, DRC and LVS run against the wrong rule deck, Magic reads the wrong `magicrc`, and the results look valid. The Makefile therefore compares `$PDK` against `REQUIRED_PDK` once when it is parsed, before any target runs:

```sh
$ sak-pdk ihp-sg13cmos5l
$ make librelane
Makefile:32: *** PDK is "ihp-sg13cmos5l", but this chip needs "ihp-sg13g2". Run `sak-pdk ihp-sg13g2` in this shell and retry, or pass REQUIRED_PDK= to skip this check.  Stop.
```

The check is a parse-time conditional at the top of the Makefile, not a prerequisite of each target, so it costs nothing and cannot be forgotten when a target is added. `help`, `clean` and `clean-all` are exempt, so the usage text and the cleanup still work under any PDK, and so is `run-summary`, which reads only the LibreLane run. The macro and IP Makefiles carry the same guard, so the recursive `make -C` calls of `build-all` are checked as well.

<!-- template-only -->
`project` is exempt too, since it only renames and deletes files of the template.
<!-- /template-only -->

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

<p align="center">
  <a href="tutorial/fig/make_open/make_open.png">
    <img src="tutorial/fig/make_open/make_open.png" alt="The sak-open.py window of make open at the top level, with only the .sch and .sym types ticked" width=80%>
  </a>
  <br>
  <em><code>make open</code> at the top level after <code>None</code> and ticking <code>.sch</code> and <code>.sym</code>: all 18 schematics and symbols of the chip and both macros, each one click away from Xschem.</em>
</p>

All file types are ticked at startup, each checkbox showing how many files of that type the tree holds. `None` and `All` untick or tick every type at once, and `Rescan` rereads the tree immediately. The filter field keeps only the files whose path contains the typed text (case-insensitive), so `inverter` reduces the list to the inverter macro. Clicking a directory heading folds it away. Hovering a button shows the file's size and age in the status line at the bottom. A right click on a button opens a menu with `Cell view` (all views of that cell, for example its `.sch`, `.sym`, `.gds` and `.nl.v`, wherever they live in the tree), `Scope here` (rescan from that file's directory), `Fold all`, `Save view` (remember the folded directories and ticked types for this tree), `Open shell` and `Copy path`.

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

Schematics and symbols that belong to one design unit share a single tabbed Xschem instance instead of one process per click. The unit is the nearest ancestor holding a `Makefile`, so each macro and the top level get their own instance. Every tab then writes its netlists to the folder that macro's `xschemrc` pins, see [Xschem Configuration](#xschem-configuration).

The tree is rescanned every 15 s, so files a running flow produces appear on their own and are highlighted for a minute. Generated directories are skipped by default: `runs/`, `sim_build/`, `obj_dir/`, `simulations/`, `__pycache__/`, `_freeze/` and `.git/`. The Xschem `simulations/` folder is one of them, so the `.raw` files show up only with `--all`. Pass extra options with `OPEN_ARGS`:

```sh
make open OPEN_ARGS=--all              # include the build outputs
make open OPEN_ARGS="--prune backups"  # skip one more directory name
```

At most 400 buttons are drawn at once, because each one is an X window, and what is left out is stated at the end of the list. That cap is easy to hit with `--all`: it pulls in roughly 19000 files at the top level and 5700 in the counter, against 66 in the inverter. Use `--all` from the folder you actually care about, or narrow it with `--prune`, rather than at the top level.

> [!NOTE]
> This target needs a display. Run it inside the container's VNC/noVNC desktop or over X11 forwarding. In a shell-only container it stops with `cannot open a window`. The `.png` and `.pdf` buttons hand the file to the desktop's registered handler, so those two need the full VNC/noVNC session and do not work over a bare X forward.


### Initialise Git Submodules

Initialises and updates the repository submodules (for example [ArtistIC](https://github.com/pulp-platform/artistic)):

```sh
make init-submodules
```

A clone made with `git clone --recurse-submodules` has them already. Run this after any other clone, or whenever submodule pointers are updated. Without `flow/artistic`, every LibreLane run of the chip stops when it loads its configuration, on the path of `CHIP_FINISH_ARTISTIC_DIR`.


### Lint the Chip RTL

To lint the chip RTL (`rtl/chip_top.sv` and `rtl/chip_core.sv`) with Verilator against the IO cells, the SRAM model and the stubs of the macros and logos, once with and once without the power pins, run:

```sh
make lint-verilog
```

Verilator cannot read the PDK model of `sg13g2_IOPadAnalog`, whose `pad` and `padres` drive each other, so the IO cells come in as black boxes that Yosys writes from that model, the way LibreLane's own lint step reads them. `rtl/lint_waivers.vlt` waives the unused and undriven signals, file names and specify blocks of the PDK models, the black boxes and the macro stubs, the missing timescales (no file of the chip sets one), the case-only difference between the `clk_pad` and `rst_n_pad` instances and their ports, and the two outputs of `inverter2` that the core leaves open, by name, so that another open pin still fails. Every other warning fails the target. The run without the power pins leaves the supply pins of the pads unconnected and so waives `PINMISSING`, the run with them checks every pin list. `make all` runs it right after `build-all`, which writes the stubs it reads. LibreLane lints the same RTL in its first step too, but its warnings do not stop the flow.


### Simulation

We use [cocotb](https://www.cocotb.org/), a Python-based testbench environment, for the verification of the chip.
The underlying simulator is [Icarus Verilog](https://github.com/steveicarus/iverilog).
Verilator cannot build the Verilog models of the IO pads, so the chip testbench stops under `SIM=verilator`.
The cocotb testbench of the `counter` macro also runs on Verilator, see [`macros/counter/README.md`](macros/counter/README.md).

The simulation targets accept an optional `CELL` variable (default: `chip_top`), except `sim-ams-cocotb` and `sim-gl-power-cocotb`, which always run the chip.
The testbench is located in `testbenches/cocotb/chip_top_tb.py`. To run the RTL simulation, use:

```sh
make sim-rtl-cocotb
```

To run the RTL simulation with the transistors of the analog macros, use:

```sh
make sim-ams-cocotb
make sim-ams-cocotb AMS_NETLIST=macros/inverter/netlist/pex/inverter_top_magic_pex_3.spice
```

In the other cocotb runs the inverter macros are empty stubs, so their outputs stay at Z. Here [SpiceBind](https://github.com/themperek/spicebind) couples Icarus Verilog to ngspice, which simulates both `inverter_top` instances from their schematic netlist or from the netlist in `AMS_NETLIST`, at the `mos_tt` corner, 1.5 V and 27 °C. Two tests check the paths from pad to pad: `bidir_PAD[3:0]` through `inverter1` to `output_PAD[15:12]`, and `analog_PAD[1:0]` through `inverter2` to `analog_PAD[3:2]`. The testbench writes four files to `testbenches/cocotb/sim_build/`:

- `inverter_top.v`, a stub with `input` and `output` ports, because SpiceBind skips the `inout` ports of `macros/inverter/final/vh/inverter_top.vh`. The directions come from the LEF of the macro.
- `chip_top_ams.sp`, the ngspice deck with both instances.
- `sg13g2_io.v`, the IO cell models of the PDK with `tran` switches in `sg13g2_IOPadAnalog`. The PDK model joins `pad`, `padres` and `padbare` with pairs of assignments that do not follow a change of value in Icarus Verilog.
- `.spiceinit`, the ngspice start-up file of the PDK, limited to one thread. SpiceBind loads ngspice as a library, which reads this file only from the folder it runs in.

> [!NOTE]
> The run checks the function, not the timing. The largest ngspice step (`AMS_TSTEP`, 1 ns) hides the inverter delay of about 0.1 ns. With 10 ps the delay is within 0.05 ns of a plain ngspice run, but the simulation takes minutes instead of seconds. A test that still runs after 10 minutes of wall clock time (`AMS_TIMEOUT_S`) ends with `Timeout` and a traceback, since a stuck SpiceBind run never ends by itself. The KLayout PEX netlist of the macro is about 60 times longer than the Magic one and runs into this limit.

To run the gate-level (GL) simulation with cocotb, use:

```sh
make sim-gl-cocotb
```

To estimate the power of the chip from the switching activity of the gate-level cocotb simulation, use:

```sh
make sim-gl-power-cocotb
```

It runs `sim-gl-cocotb`, converts the waveform to `testbenches/cocotb/sim_build/chip_top.vcd` with `fst2vcd`, and runs OpenSTA with `scripts/sim_gl_power.tcl` at the default corner `nom_typ_1p50V_25C`. OpenSTA reads the Liberty files of the standard cells, the IO cells and the SRAM, the chip netlist `netlist/nl/chip_top.nl.v` with the SPEF `netlist/spef/chip_top.nom.spef` and the SDC `netlist/sdc/chip_top.sdc` that `copy-netlist` copies from the LibreLane run, and the final netlist and SPEF of the `counter_top` macro for both instances. The counters thus count with their cells and wires, while the Liberty model of the macro has no power data. The report `verification/reports/sim_gl_power_cocotb.rpt` lists the power per group (`Macro` holds the SRAM, `Pad` the IO cells) and per macro instance, and the target fails if a pin gets no activity from the simulation. The inverter macros have no Liberty file and count as 0 W, and the outputs drive the 6 fF of `OUTPUT_CAP_LOAD` in the SDC instead of a board. The other limits are those of the counter macro, see [`macros/counter/README.md`](macros/counter/README.md#gate-level-power-estimation).

A bench that simulates a wrapper around `chip_top`, for example to preload the SRAM before a gate-level run, names the wrapper in `COCOTB_WAVE_TOP`, since the waveform file carries its name, and the path of the chip in it in `POWER_SCOPE`, such as `chip_tb/dut`, with `/` between the levels. Set them in the `Makefile` when every run of the bench uses the wrapper, and on the command line when only some runs do. Both default to `chip_top`. `make sim-view-cocotb` opens the waveform of `COCOTB_WAVE_TOP` as well, but the view files of the bench name the signals under `chip_top`, so a wrapped waveform needs views of its own.

To run the gate-level simulation with Xschem, use:

```sh
make sim-gl-xschem
make sim-gl-xschem TB=<testbenchname>
```

The testbench is selected with the `TB` variable, given without the `.sch` extension (default: `<CELL>_tb_tran`). All testbench schematics are located in `testbenches/xschem/`, and the generated netlists are written to `testbenches/xschem/simulations/`.

Every testbench pulls in a FET `.save` file through its `SAVE` code block (for example `.include chip_top_tb_tran.save`). That file lists the operating-point parameters of every transistor (`ids`, `gm`, `gds`, `vth` and so on), which the `annotate_fet_params` symbols and the `Annotate OP` launcher read back from the raw file. The include uses the bare file name, so it resolves inside `testbenches/xschem/simulations/`, where ngspice runs. Both `sim-gl-xschem` and the schematic's `Simulate` launcher write the file on every run, so it always matches the devices currently in the schematic and a fresh clone needs no manual export. Xschem's **IHP > Create FET .save file** menu entry writes the same file by hand.

The simulation runs in **batch mode**: the target netlists the testbench with `xschem netlist` and then invokes `ngspice -b` directly instead of using `xschem simulate`. `xschem simulate` would spawn an interactive ngspice in a terminal detached from `make`: the target would return immediately, the result would never be checked, and the process (with its X server) would leak. Running the simulator directly makes `make` block until the run finishes and see its exit status.

Because the run is headless, the `plot` commands in a testbench's `.control` block are a no-op and no plot windows appear. Every testbench instead exports its results with `wrdata` to `testbenches/xschem/plot_simulations/data/`, from where they are plotted with `sim-view-xschem`.

> [!NOTE]
> `sim-gl-xschem` is part of `sim-all`, but it may take a long time depending on the hardware used.

To plot the Xschem simulation results, use `sim-view-xschem`. It runs a plotting script from `testbenches/xschem/plot_simulations/` (`SIM_PLOT_DIR`), selected with the `SCRIPT` variable, given without the `.py` extension (default: `plot_<CELL>`), and reproduces the plots of the testbench's `.control` block with matplotlib from the exported data in `plot_simulations/data/`:

```sh
make sim-view-xschem                      # run the default plotting script (plot_chip_top)
make sim-view-xschem SCRIPT=<scriptname>  # run another plotting script
```

The target runs `SHOW_PLOTS=1 python3 testbenches/xschem/plot_simulations/$(SCRIPT).py`. Every script writes its figures to `testbenches/xschem/plot_simulations/figures/`. Run through `sim-view-xschem`, the script additionally opens the plot windows when a display is available (e.g. the container's X/VNC session). Headless, only the figures are written.

> [!NOTE]
> `sim-view-xschem` is intentionally **not** called by `sim-all`.
> It opens the generated Python figures, which blocks the shell until the window is closed.
> It is designed for interactive use and must be called manually after the simulation has completed.

The cocotb simulations generate a waveform file under `testbenches/cocotb/sim_build/chip_top.fst`.
You can view it with a waveform viewer such as [GTKWave](https://gtkwave.github.io/gtkwave/) or [Surfer](https://surfer-project.org/).
The waveform viewer can be changed with `WAVEFORM_VIEWER=<gtkwave|surfer>` (default: `gtkwave`).

```sh
make sim-view-cocotb                                          # view chip_top waveform with GTKWave (default)
make sim-view-cocotb WAVEFORM_VIEWER=surfer                   # use Surfer instead
```

Each cocotb simulation folder contains a pre-configured waveform layout file (`<CELL>_tb.gtkw` for GTKWave, `<CELL>_tb.surf.ron` for Surfer).
The view target loads it automatically together with the current `.fst`, so signal formatting is preserved across runs.

To run all non-interactive simulation targets in sequence (RTL cocotb, AMS cocotb, GL cocotb, the power estimate from GL cocotb and GL Xschem), use:

```sh
make sim-all
```

> [!NOTE]
> `sim-view-cocotb` is intentionally **not** called by `sim-all`.
> It opens a waveform viewer GUI (GTKWave or Surfer), which blocks the shell until the window is closed.
> It is designed for interactive use and must be called manually after the simulation has completed.

> [!NOTE]
> `sim-view-xschem` is intentionally **not** called by `sim-all` either. Run it manually with
> `make sim-view-xschem SCRIPT=plot_chip_top` after the simulation has completed.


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

These targets are also available for the digital macros. After the LibreLane flow completes successfully, the generated views are saved under `flow/final/`. `librelane-synth` saves none, so run the full flow again before the copy targets: `copy-reports` and `add-logo-fill` read the last run and fail on a synthesis-only one, and `copy-gds`, `copy-netlist` and `copy-render` would copy the views of an older run from `flow/final/`.


### View the Design

After completion, you can view the design using the OpenROAD GUI:

```sh
make librelane-openroad
```

Or using KLayout:

```sh
make librelane-klayout
```

These commands are also available for the digital macros.


### Copy Important Reports

To copy the Yosys synthesis checks, antenna reports, post-PnR timing summary, per-corner power reports, IR-drop report, the DRC reports of a run with DRC steps, LVS report, manufacturability report, and the metrics of the run (`metrics.json` and `metrics.csv`, every count, slack and area the flow measured) from the latest LibreLane run into `verification/reports/`, run:

```sh
make copy-reports
```

This only works if the latest run completed without errors. It first removes the reports, the run summary and the manifest that are there, so that a copy that stops leaves no mix of two runs, and keeps the reports of the other targets. This command is also available for the digital macros.

> [!NOTE]
> `make build-top` copies no DRC report of the flow, since it runs `librelane-nodrc`: the flow's KLayout DRC trips on IHP's `metal1_pin_offgrid` rule on the pad ring ([IHP-Open-PDK#683](https://github.com/IHP-GmbH/IHP-Open-PDK/issues/683#issuecomment-4065791975)). The [DRC targets](#design-rule-check-drc) check the GDS afterwards. `copy-reports` copies `drc.magic.rpt` and `drc.klayout.json` only from a run with the matching DRC step (`librelane`, `librelane-magicdrc` or `librelane-klayoutdrc`), and removes a copy of an earlier run otherwise.


### Record the Build

To record the container image tag, the PDK and its commit, the LibreLane version and the git commit of the chip run in `verification/reports/manifest.txt`, run:

```sh
make manifest
```

`make build-top` runs it after `copy-reports`, which removes the manifest that is there. The sources line reads `uncommitted changes` when the `Makefile`, `rtl/` or `flow/` differ from the commit or hold new files, and `committed` otherwise. The views of the macros and IP blocks are left out, since `make all` rebuilds them from unchanged sources into other bytes. It reads the image and the PDK of the shell it runs in, so run it in the container of the run. Git refuses a repository that another user owns, for example one mounted from Windows into the container: the git and sources lines then read `unknown`, and the message of git names the `git config --global --add safe.directory` line that allows it.


### Summarize the Run

To summarize the latest LibreLane run with `sak-run-summary.py` in `verification/reports/run_summary.txt` (setup and hold slack per corner, the DRC, LVS, antenna and routing counts, the area, the slowest steps and the final views), run:

```sh
make run-summary
```

It fails on a non-zero DRC, LVS, antenna or routing count, on a setup or hold violation and on a run that wrote no final metrics. A `-` instead of a count means that the run skipped that check (`librelane-nodrc` skips both DRC steps), so a run that LibreLane's `--to` stopped early can pass. `make build-top` runs it last, on the complete run it has just made, so the outputs of a failing run are copied before it stops. `make copy-reports` removes the run summary that is there, so run `run-summary` after it. `--max 0` lists every step, so the slowest steps are those of the whole run and not of its first 20.

The last line, `Warnings (worst corner)`, counts the pins above the maximum slew and the maximum capacitance in the worst corner. They fail neither the target nor the LibreLane run, so `clean` in the first line does not cover them. `checks.rpt` in each corner folder of `*-openroad-stapostpnr/` of the run lists the pins.


### Copy the Final GDS

To copy and compress the latest GDS from `flow/final/gds/` into `layout/`, run:

```sh
make copy-gds
```

`gzip -n` leaves the file name and the date out of the gzip header, so the same GDS gives the same `.gds.gz`.


### Copy the Final Netlist

To copy the latest SPICE, PnL, and NL netlists from `flow/final/spice/` into `netlist/spice/`, from `flow/final/pnl/` into `netlist/pnl/`, and from `flow/final/nl/` into `netlist/nl/`, the SPEF of the nominal corner from `flow/final/spef/nom/` into `netlist/spef/`, and the SDC from `flow/final/sdc/` into `netlist/sdc/`, run:

```sh
make copy-netlist
```

This only works if the latest run completed without errors.


### Copy the Final Render

To copy the latest LibreLane chip render from `flow/final/render/` into `render/img/`, run:

```sh
make copy-render
```

This creates `render/img/chip_top_librelane.png`. This only works if the latest run completed without errors.


### Render Top Layout

Renders the final top-level GDS `layout/chip_top_logo_fill.gds.gz` (with logo and filler) with `sak-render.py` from the [IIC-OSIC-TOOLS](https://github.com/iic-jku/IIC-OSIC-TOOLS):

```sh
make render-gds
```

Three images are written to the `render/img/` folder:

- `chip_top_white.png` and `chip_top_black.png`: all physical mask layers, on a white and on a black background.
- `chip_top_black_TM2.png`: only `TopMetal2`, `TopVia2`, the `TopMetal2` filler and `Passiv` on a black background, which shows the chip logo and the padframe.

All three images are 2048 px wide and rendered with 4x oversampling. `sak-render.py` reads the layer colours from the PDK's own KLayout layer properties and crops to the drawn geometry, so the images have no border margin.

This only works if the latest run completed without errors. This command is also available for the digital macros.


### Build Bondpad

To build the bondpad in the `ip` folder, run the following command:

```sh
make build-bondpad
```


### Build RF Pad

To build the [RF pad](ip/sg13g2_ip__rfpad_70x70/README.md) in the `ip` folder, run the following command. The chip does not use it by default, the README of the IP lists what a chip needs for it.

```sh
make build-rfpad
```


### Build Logos

To build the logos in the `ip` folder, run the following command:

```sh
make build-logos
```


### Build Macros

To build a specific macro, run the corresponding target from the `Makefile`. To build all currently enabled macros, run:

```sh
make build-macros
```

#### Build Digital Macros

The following command builds the `counter` digital macro:

```sh
make build-counter
```

For each digital macro this dispatches to its in-tree `make all`, which runs the macro's full flow: lint, build (FPGA and LibreLane, including netlists and the XSPICE model), verify (DRC and LVS within the LibreLane flow, then `lec` and `lec-mutant` against the RTL), extract (`magic-pex` on the hardened GDS) and simulate. The simulations run after the build, so the gate-level simulations run on the netlists produced by this build.

The FPGA part of that build emulates the macro on a board. It covers three boards across two FPGA architectures (Lattice iCE40 and Lattice ECP5), selected with `BOARD=`, and defaults to the pico-ice. See [macros/counter/fpga/README.md](macros/counter/fpga/README.md) for the board list, the toolchain notes, and how to add a further one.

> [!TIP]
> Each macro has its own `Makefile` and `README.md` with additional targets, such as linting, simulation, and verification.
> For example, to lint the counter or run its simulation, refer to [macros/counter/README.md](macros/counter/README.md).

#### Build Analog Macros

Each analog macro has a `klayout-verify` target that runs DRC, LVS, and PEX for the top-level cell, a `gdscheck-drc` target for the gdscheck DRC, and a `magic-verify` target that runs LVS and PEX. `magic-drc` runs the Magic DRC on its own.

To build the inverter macro:

```sh
make build-inverter
```

For each analog macro this dispatches to its in-tree `make all`, which runs the macro's full flow: verify (DRC, LVS, PEX), build, and simulate. The simulations run after the verification, so the top-level testbench includes the PEX netlist produced by this run.

All analog macros are included in `build-macros` alongside the digital macros.


### Build Top

To run LibreLane for the top-level chip, including the logo and the fill structures, copy the resulting reports, both GDS, the netlist, and the chip render back into the source tree, record what built it, render the final GDS, and summarize the run, run:

```sh
make build-top
```

Internally this executes (in order): `librelane-nodrc` -> `copy-reports` -> `manifest` -> `copy-gds` -> `copy-netlist` -> `copy-render` -> `render-gds` -> `run-summary`.

> [!NOTE]
> `build-top` runs `librelane-nodrc` on purpose: the flow's KLayout DRC trips on IHP's `metal1_pin_offgrid` rule on the pad ring ([IHP-Open-PDK#683](https://github.com/IHP-GmbH/IHP-Open-PDK/issues/683#issuecomment-4065791975)), and the [DRC targets](#design-rule-check-drc) check the GDS afterwards, with KLayout, gdscheck or Magic.


### Build All

To initialise submodules, build the bondpad and the RF pad, build the logos, build the macros, and run the full `build-top` flow, run:

```sh
make build-all
```

This is useful if you want to rebuild the chip from scratch. Clone the repository, enter the IIC-OSIC-TOOLS environment, and run `make build-all`.


### Add Logo and Fill

The LibreLane flow adds the chip logo and the fill structures itself, with two steps from the plugin [`flow/librelane/plugins/librelane_plugin_chip_finish.py`](flow/librelane/plugins/librelane_plugin_chip_finish.py) in place of `KLayout.Filler`, after the seal ring:

- `ChipFinish.Logo` draws `flow/logo/chip_logo_mono.png` with [ArtistIC](https://github.com/pulp-platform/artistic) on TopMetal2 and adds nofill rectangles (`134/23`, `126/23`) 20 µm around it. It puts the logo and the contents of the `chip_top` top cell, its pins and labels with them, into the new top cell `chip_top_logo_fill`, since the top-level LVS compares pin names only on the top cell.
- `ChipFinish.Fill` adds the fill with the tool in `FILLER`, checks it and adds the die outline on `189/0` for the density checks. The step fails when fill lies on a layer's drawing or its nofill datatype, metal fill on `NoMetFiller`, or fill outside the seal ring, and when `klayout` or `magic` leave a fill layer empty. `gdsfill` skips a layer that already meets its density target, so for it an empty layer is a warning.

Both steps write `chip_top_logo_fill.gds`, whose top cell `chip_top_logo_fill` holds the contents of the `chip_top` top cell, the logo and the fill. The GDS of the flow stays `chip_top.gds` without logo and fill, and `make copy-gds` copies both into `layout/`. The `CHIP_FINISH_*` variables in `flow/librelane/config.yaml` set the logo image, its position relative to `CORE_AREA`, the fill layers with their keep-outs and the KLayout fill distances.

The `FILLER` parameter selects the fill tool:

| `FILLER` | Tool | Notes |
| --- | --- | --- |
| `klayout` _(default)_ | KLayout filler macros of the PDK | Fill distances from `CHIP_FINISH_KLAYOUT_DISTANCES`, set in copies of the macros. Gives the same layout as the former `scripts/add_logo_fill.sh`, whose output passes `klayout-drc-minimum` and `gdscheck-drc-regular` on this chip. |
| `magic` | `generate_fill.py` of the PDK | Fixed fill pattern. Needs the `generate_fill.py` of image 2026.12 or later, which carries [IHP-Open-PDK#1382](https://github.com/IHP-GmbH/IHP-Open-PDK/pull/1382): without it, the script also fills the band between the seal ring and the die edge ([IHP-Open-PDK#1381](https://github.com/IHP-GmbH/IHP-Open-PDK/issues/1381)), so the step fails. |
| `gdsfill` | [gdsfill](https://github.com/aesc-silicon/gdsfill) | Fills towards a density target per layer (`CHIP_FINISH_GDSFILL_CONFIG`). Needs gdsfill 0.1.12 or later, which image 2026.12 ships: 0.1.11 fills the nofill layers and `NoMetFiller` ([gdsfill#56](https://github.com/aesc-silicon/gdsfill/issues/56)), so the step fails with it. |

To redo only the logo and the fill on the last LibreLane run, for example with another fill tool, run:

```sh
make add-logo-fill
make add-logo-fill FILLER=gdsfill
```

This reruns `ChipFinish.Logo` and `ChipFinish.Fill` on the state of the last LibreLane run in `flow/librelane/runs/`, which has to be a complete run of a `librelane*` target, and copies `chip_top_logo_fill.gds.gz` into `layout/`. Without such a run, for example on the committed GDS, the two steps run on a given GDS in a new run, which writes `chip_top_logo_fill.gds` into its `*-chipfinish-fill` step folder:

```sh
gzip -dc layout/chip_top.gds.gz > /tmp/chip_top.gds
PYTHONPATH=flow/librelane/plugins librelane flow/librelane/config.yaml --pdk ${PDK} --pdk-root ${PDK_ROOT} --manual-pdk \
    -c CHIP_FINISH_FILLER=klayout --from ChipFinish.Logo --to ChipFinish.Fill -e gds=/tmp/chip_top.gds
```


### Design Rule Check (DRC)

Runs DRC on the GDS layout in `layout/`. All three flows use `sak-drc.sh` and write their reports into per-cell run folders: `verification/drc/<CELL>.magic.drc/` (Magic), `verification/drc/<CELL>.klayout.drc/` (KLayout, `.lyrdb`) and `verification/drc/<CELL>.gdscheck.drc/` (gdscheck, `.lyrdb`). The run folders are wiped at the start of each run, so they always reflect the latest run only.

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

The `DRC_JOBS` parameter (`sak-drc.sh -j`) sets how many jobs one run uses at most. The default is 4, or the CPU count if lower, for KLayout and every CPU the container may use for gdscheck, which runs as one process with that many threads. Up to 4 jobs, `precheck` and `macro` run as one KLayout process with that many threads, and `regular` runs its four rule sets (main, extra rules, density and antenna) as parallel processes and writes the reports of the last three into the subfolders `maximal/`, `density/` and `antenna/` of the run folder. Above 4, `run_drc.py` splits the rule deck into its tables, one process each, and merges their reports into one. That only pays off for large layouts, for example `DRC_JOBS=8` to `16` for the full chip on a server, since every KLayout process needs about 0.5 GiB of RAM plus the layout.

**KLayout DRC (minimum)** runs a pre-check (`precheck`) KLayout DRC on the final top-level layout with logo and fill structures. `make all` runs it as its first DRC:

```sh
make klayout-drc-minimum
```

**KLayout DRC (regular)** runs a full (`regular`) KLayout DRC on the final top-level layout with logo and fill structures. It also runs the advisory recommended rules, and the chip fails 209 items where IHP's bondpad PCell meets its IO cells: 169 `Pad.fR_*` on the metal that leaves each pad into its IO cell and 40 `Pad.d1R` from the pad openings to the `Activ` of the IO cells. So `make all` runs `klayout-drc-minimum` instead. Run the full check on its own before a tapeout:

```sh
make klayout-drc-regular
make klayout-drc-regular DRC_JOBS=16
```

**KLayout DRC** runs a KLayout DRC at the selected `DRC_LEVEL`:

```sh
make klayout-drc
make klayout-drc CELL=chip_top
make klayout-drc CELL=chip_top DRC_LEVEL=regular
```

**Magic DRC** runs Magic's full DRC on the layout (`sak-drc.sh -m -p`), hierarchically except for the cells whose names match the IO and SRAM lists of the PDK (`libs.tech/magic/read_*_gds.tcl`). Read hierarchically, those cells report false errors, so Magic flattens them, as LibreLane's `Magic.DRC` does with `MAGIC_GDS_FLATGLOB`:

```sh
make magic-drc
make magic-drc CELL=chip_top
```

**gdscheck DRC** runs [gdscheck](https://github.com/aesc-silicon/gdscheck) (`sak-drc.sh -g`), a standalone DRC engine with its own IHP rule decks built into the binary. The DRC levels map onto its suites: `precheck` runs `precheck` (IHP's open-source precheck subset, which includes the density rules, so a single macro fails it), `macro` runs `core` (all geometric rules without density and antenna) and `regular` runs `main` (all rules, density and antenna included). The `GDSCHECK_SUITE` parameter (`sak-drc.sh -s`) replaces this mapping and also reaches the suites `density`, `antenna` and `recommended` (the advisory rules whose names end in `R`, not part of `main`). `gdscheck list-suites --process ihp-sg13g2` lists them. The `GDSCHECK_DECKS` parameter (`sak-drc.sh -D`) runs single rule decks instead of a suite, comma-separated, for example `activ,gatpoly` while working on those layers, and `gdscheck list-decks --process ihp-sg13g2` lists them. It cannot be combined with `GDSCHECK_SUITE`. The IHP layer decks include their fill and density rules, so a single cell can fail a deck run on a rule that `macro` does not check, for example the JKU logo on `M5.j` and `M5Fil.h` with `GDSCHECK_DECKS=metal5`.

**gdscheck DRC (minimum)** runs the `precheck` suite on the final top-level layout with logo and fill structures:

```sh
make gdscheck-drc-minimum
```

**gdscheck DRC (regular)** runs the `main` suite on the final top-level layout with logo and fill structures. `make all` runs it after the KLayout DRC:

```sh
make gdscheck-drc-regular
```

**gdscheck DRC** runs gdscheck at the selected `DRC_LEVEL`, `GDSCHECK_SUITE` or `GDSCHECK_DECKS`:

```sh
make gdscheck-drc
make gdscheck-drc CELL=chip_top
make gdscheck-drc CELL=chip_top_logo_fill GDSCHECK_SUITE=density
make gdscheck-drc CELL=chip_top_logo_fill GDSCHECK_DECKS=metal1,via1
```

> [!NOTE]
> KLayout is the sign-off DRC. Magic and gdscheck give a second and a third opinion, and Magic reports violations in IHP's own cells that the KLayout deck passes:
>
> - The `SG13_dev` `pmos` PCell draws an nBuLay ring under its n+ tap ring when `guardRingType` is `nwell`, as in the inverter. Magic reports `NBL.d` against the NWell next to that ring, 4 times in `inverter_top` ([IHP-Open-PDK#1341](https://github.com/IHP-GmbH/IHP-Open-PDK/issues/1341)). Its `NBL.f` between the ring and the PMOS diffusion inside it is gone in the `2026.12` image, whose PDK carries the fix [IHP-Open-PDK#1340](https://github.com/IHP-GmbH/IHP-Open-PDK/pull/1340). The KLayout deck checks `NBL.f` only against P+ Activ in PWell, as IHP aligned it with the commercial deck in [IHP-Open-PDK#700](https://github.com/IHP-GmbH/IHP-Open-PDK/pull/700). Which reading is right is open in [IHP-Open-PDK#954](https://github.com/IHP-GmbH/IHP-Open-PDK/issues/954). gdscheck reads `NBL.f` like the KLayout deck since [aesc-silicon/gdscheck#51](https://github.com/aesc-silicon/gdscheck/pull/51), so gdscheck 0.2.3 of the `2026.12` image passes the inverter and the chip.
> - Read hierarchically, Magic reports "This layer can't abut or partially overlap between subcells" in IHP's IO pads, and overlap and `M2.d` errors in the SRAM macro. `magic-drc` flattens the subcells the PDK lists for both, which removes them ([IHP-Open-PDK#794](https://github.com/IHP-GmbH/IHP-Open-PDK/issues/794), [iic-jku/IHP-Open-PDK#89](https://github.com/iic-jku/IHP-Open-PDK/pull/89)) and leaves `Cnt.c` in the SRAM macro ([IHP-Open-PDK#1024](https://github.com/IHP-GmbH/IHP-Open-PDK/issues/1024)).
>
> A flow stops on a violation of any engine it calls, so the flows leave the Magic DRC out until the fixes are in the container: its lines are commented out in `magic-verify`, in the IP `all` and in `make all`, and `magic-drc` still runs it on its own. Upstream calls gdscheck experimental, so a clean gdscheck run is no sign-off on its own.


### Top-Level Layout Versus Schematic (LVS)

LibreLane's own LVS ([`verification/reports/lvs.netgen.rpt`](verification/reports/lvs.netgen.rpt)) extracts the DEF with every standard cell, pad and macro as its LEF abstract and compares it with the powered Verilog. It never reads the GDS, and it compares no transistor of any macro. The top-level LVS compares the GDS itself with a transistor-level reference netlist of the whole chip, once with KLayout and once with Magic + Netgen:

```sh
make klayout-lvs                          # KLayout LVS of layout/chip_top.gds.gz
make magic-lvs                            # Magic + Netgen LVS of layout/chip_top.gds.gz
make klayout-lvs CELL=chip_top_logo_fill  # the same on the delivery GDS with logos and fill
make magic-lvs CELL=chip_top_logo_fill
```

`make all` runs both engines on `chip_top_logo_fill`, the GDS that goes to the foundry, after the DRC, and only their results are committed. On a compute server with eight runs sharing it, KLayout took 12 min and Magic + Netgen 11 min on `chip_top_logo_fill`.

**Reference netlist.** `klayout-lvs-netlist` and `magic-lvs-netlist` build it with [`scripts/lvs_top.py`](scripts/lvs_top.py) from the netlists the GDS was made from, listed in [`flow/lvs/config.yaml`](flow/lvs/config.yaml), and write it to `netlist/schematic/<CELL>_klayout.cdl` and `netlist/schematic/<CELL>_magic.spice`:

| Part of the chip | Netlist (KLayout / Netgen) |
| --- | --- |
| Pad ring, glue logic, macro instances | [`netlist/pnl/chip_top.pnl.v`](netlist/pnl/chip_top.pnl.v), the powered netlist LibreLane wrote |
| Digital macro `counter_top` | [`macros/counter/final/pnl/counter_top.pnl.v`](macros/counter/final/pnl/counter_top.pnl.v) |
| Analog macro `inverter_top` | [`inverter_top_klayout.cdl`](macros/inverter/netlist/schematic/inverter_top_klayout.cdl) / [`inverter_top_magic.spice`](macros/inverter/netlist/schematic/inverter_top_magic.spice), the netlists its own LVS matched |
| Standard cells | PDK `sg13g2_stdcell.cdl` / `sg13g2_stdcell.spice` |
| IO cells | PDK `sg13g2_io.cdl` / `sg13g2_io.spice` |
| SRAM | PDK `RM_IHPSG13_1P_1024x32_c2_bm_bist.cdl` / the pin list of the same file, a black box for Netgen |

The script turns the Verilog into subcircuit calls with the pins mapped by name and applies the changes `config.yaml` lists. Each one is a fact of the input files, not of the layout:

- `no_devices`: the bondpads and logos hold metal, passivation openings and labels only, so they are left out by their exact name.
- Taps: the IO cells tie their wells with `ptap1` cards to a global `sub!`. KLayout runs with `--disable_tap_extraction` and Magic extracts no tap devices, so the script removes each tap card and merges its two nets.
- `pin_alias`: `padbare` of `sg13g2_IOPadAnalog` is the bond pad metal of `pad`. The PDK CDL has no such pin, and the PDK SPICE joins it to `pad` with a 1 mΩ resistor that the layout does not draw, so the script leaves the resistor out.
- `join`: `VSS` and `IOVSS` are one net in the layout, joined through the substrate.
- `flatten`: the IO clamps, diodes and three pad types split a net into pieces that only their parent joins, and the SRAM GDS draws small cells flat or puts their devices into the parent. These cells are expanded into their callers, so that the comparer flattens their layout twins too.
- `rename`: the SRAM CDL comes from another version of IHP's generator than its GDS, so its cells are renamed to the GDS names. Without them the comparer flattens all 32768 bit cells into one circuit and does not finish.
- `card_edit`: the SRAM bit cell draws its LVS-only metal separators 0.20 µm wide, its CDL writes them 0.26 µm wide.
- `black_box`: Magic cannot extract the SRAM, so Netgen compares it by its pin names only (`sak-lvs.sh -B`). KLayout compares it at device level.
- `magic_flatten`, Netgen only: five small cells inside the IO cells get the implant of a shared diffusion from a neighboring cell. Magic extracts each cell on its own and would short the output enable of the bidir pads to `vdd`, so it reads these cells flat (`sak-lvs.sh -F`).
- `diode_wl`, Netgen only: Magic writes W and L of a diode in the order of its orientation, so both netlists get the longer side as W (`sak-lvs.sh -D`).
- The counter macro's GDS carries its own copy of each standard cell, renamed to `sg13g2_inv_1$1` and so on when LibreLane merged the GDS. Inside `counter_top` the reference calls these names.
- KLayout gives a layout cell a pin only for a net that leaves the cell. A port that no instance connects, such as the output of the clock tree's load inverter, is therefore left out of that cell for KLayout.

The header of each reference netlist lists every change and the MD5 of every input, so the netlist can be read and checked on its own.

**Reference and schematic.** The reference is digital on top: it starts from the netlist LibreLane placed and routed, so it holds every cell of the layout. The Xschem schematic [`schematic/xschem/chip_top.sch`](schematic/xschem/chip_top.sch) is drawn by hand for the simulations (`sim-gl-xschem`) and the documentation and is no LVS reference. It holds the pads and the four macro instances, but not the corner and filler cells of the pad ring, the SRAM, the glue logic of `chip_core` (the XOR of the SRAM output on `output_PAD[16]`) or the cells LibreLane adds: tie cells, buffers, the load inverter of the clock tree, delay cells of the hold repair, antenna diodes, decaps and fillers. Only `make check-ports` compares it with the chip, and only the pins of its symbol, so a change of the top-level connections starts in `rtl/chip_top.sv` and `rtl/chip_core.sv`, and the schematic follows by hand.

**KLayout** runs `sak-lvs.sh -k`, the PDK's `run_lvs.py` in deep mode with `--disable_tap_extraction`, with `-J VSS,IOVSS` for the joined grounds. **Magic + Netgen** runs `sak-lvs.sh -m -H`: Magic extracts the GDS hierarchically, because a flat comparison of the chip does not finish, and Netgen compares it with the PDK setup, `mm_ok` deleted and the lines of [`flow/lvs/netgen_setup.tcl`](flow/lvs/netgen_setup.tcl) (`-N`), where the IO SPICE writes `R` next to W and L of a poly resistor and Magic does not. `lvs_top.py sak-args` takes the options of both engines from `flow/lvs/`. KLayout compares every cell at device level, the SRAM included. Netgen does the same except for the SRAM, which it compares by its pins (`black_box`).

**Delivery GDS.** Both engines compare pin names only on the top cell. `ChipFinish.Logo` therefore merges the top cell of `chip_top`, with its routing, pin shapes and labels, into the new top cell `chip_top_logo_fill`, which also holds the logo and the fill cells (see [Add Logo and Fill](#add-logo-and-fill)). The run on the delivery GDS checks every pad name as the run on `chip_top` does, and both references write the chip under the name `chip_top_logo_fill`. `lvs_top.py` stops on a delivery GDS that still holds `chip_top` as a cell of its own: there the pad labels sit below the top cell, Netgen pairs the pins of `chip_top` by their connections, and two swapped pad labels would pass.

**Verdict.** For KLayout, `sak-lvs.sh` decides. With `-J` it judges the `.lvsdb` instead of taking the deck's verdict: every circuit pair has to match (a child that fails turns all its parents `Skipped` without naming a mismatch there), the pair of the checked cell has to be among them, and a report cut off while KLayout writes it fails. Every error KLayout records inside a matched pair fails the run as well, except the port mismatch that follows from `join`: the net of the joined `VSS` and `IOVSS` keeps both labels where the reference has one port (`-J`). The deck counts it as a failed comparison, which is why its own verdict is not used. Without `-J`, as on a chip without `join`, `sak-lvs.sh` takes the deck's verdict, which fails on any port mismatch. `lvs_top.py check` records the exit code of `sak-lvs.sh` with the circuit pairs of the report and each pair that did not match, and fails if the report contradicts an exit code of 0. For Netgen, `sak-lvs.sh` decides too: the report has to end with `Circuits match uniquely.` without property errors, and a cell that is empty in one netlist only, which Netgen then compares by its pins, fails. `lvs_top.py check` records that exit code in the same way, with the final result of the report. The result goes to `verification/lvs/<CELL>.klayout.lvs/<CELL>.lvs.summary` and `verification/lvs/<CELL>.magic.lvs/<CELL>.lvs.summary`. The KLayout database (`<CELL>.lvsdb`, 130 to 270 MB), both extracted netlists, the copy of the reference that Netgen reads and the Netgen setup that `sak-lvs.sh` writes stay in the run folders and are not committed. To see a mismatch, open the `.lvsdb` in KLayout (`Tools > Netlist Browser`, `File > Open`) together with the GDS.

**Negative control.** A pass only counts if a wrong reference fails. `--plant <cell>/<instance>:<pin>,<pin>` swaps two nets in the reference, `--plant <cell>/<instance>:<param>=<value>` changes a device parameter, for example `D` and `RESET_B` of a flip-flop inside the counter macro:

```sh
python3 scripts/lvs_top.py netlist --engine klayout --top chip_top --cell chip_top --plant counter_top/_66_:D,RESET_B -o /tmp/planted.cdl
sak-lvs.sh -k -J VSS,IOVSS -w /tmp/planted -s /tmp/planted.cdl -l layout/chip_top.gds.gz -c chip_top   # must exit 1
```

A wrong label is planted in the GDS instead, by editing a label in the top cell of `chip_top_logo_fill` in KLayout: swapping two pad labels, swapping `VSS` and `IOVDD` or deleting a pad label fails both engines.

**Adding a macro.** Add its powered netlist (digital) or its LVS netlists (analog) to `config.yaml`. A cell the chip instantiates that no listed netlist defines stops the script with its name.

**Limits.** Since `VSS` and `IOVSS` are one net here, a metal short between them is invisible to the top-level LVS, and so is a missing label on one of the two. LibreLane's DEF-based LVS keeps them apart and sees it. The SRAM is compared at device level by KLayout only.


### Logic Equivalence Check (LEC)

To prove the chip netlist `netlist/nl/chip_top.nl.v` equivalent to the RTL (`rtl/chip_top.sv` and `rtl/chip_core.sv`) with [EQY](https://github.com/YosysHQ/eqy), run:

```sh
make lec
make lec LEC_NETLIST=<netlist>   # another unpowered netlist
```

`flow/eqy/chip_top.eqy` reads the RTL with yosys-slang and the netlist with the cell functions of the Liberty file, the same way as the `lec` of the counter (see [macros/counter/README.md](macros/counter/README.md)). It reads the netlist and the PDK views under fixed names, so `make lec` links them into `flow/eqy/` as `gate.nl.v`, `stdcell.lib.gz`, `io.v` and `sram.lib.gz`. On both sides the macros, the SRAM and the IO cells are black boxes, whose pins become ports: the proof covers the glue logic of `chip_core`, the tie-offs and every connection to a pin of these black boxes, the analog ones included, and the buffers and the clock tree of the flow. An `inout` pin that the RTL leaves open is not proved open: tied in the netlist to a constant or to another open pin, it passes, and so can a tie to a net that a macro or an IO cell drives, while a tie to a net that a standard cell drives fails. The template has six such pins, `padbare` of the analog pads 0 and 1, `padres` of the pads 2 and 3, and `vout3` and `vout4` of `inverter2`. The cells without logic (supply pads, pad ring corners, fillers and power cuts, bondpads, logos) are removed. All of it is one partition, which the chip proves in about a second. `make all` runs it after `build-all`, so on the netlist of that build. A new macro adds its stub to the `read_verilog -lib` lines of both sides, and its cell to the `expose -evert` lines.


### Check the Macros in the Chip GDS

To XOR each macro and IP block in `layout/chip_top_logo_fill.gds.gz` against the GDS it comes from (the `final/gds/` view of the macro or IP block, the PDK GDS of the SRAM), run:

```sh
make check-macro-xor
```

It compares the shapes of each cell flat with `sak-gds-xor.py`, layer by layer, and fails on any geometry difference, which it writes to `verification/xor/<cell>.xor.gds` to load over the layout in KLayout. Labels are not compared, the top-level LVS reads the pin names. The cell is found by its name, so it checks the copy of that name in the chip GDS. A difference means that the chip carries another copy of the cell than the one that was verified on its own: a macro rebuilt after the chip run, or a cell the flow changed when it merged the GDS. `MACRO_GDS` in the `Makefile` lists the cells, so a new macro adds its line there. `make all` runs it after `build-all` and `lec`.


### Build Xschem PEX Symbol

Builds the Xschem symbol the PEX flow needs, `schematic/xschem/<CELL>_pex.sym`, from the regular cell symbol `schematic/xschem/<CELL>.sym`:

```sh
make symbol-pex                  # build chip_top_pex.sym from chip_top.sym
make symbol-pex CELL=<cellname>  # build the PEX symbol of another cell
```

The generated symbol is a copy of `<CELL>.sym` with two changes: `type=subcircuit` becomes `type=primitive`, and the pin boxes the extracted netlist has no port for are dropped. Everything else (the remaining pin boxes and their order, every text label, `format`, `spectre_format`, `template`, graphics) is inherited, which is exactly what the PEX flow needs:

- **`type=primitive`** stops Xschem from descending into a schematic of the same name. There is no `<CELL>_pex.sch`, so the instance line is emitted as it stands and the subcircuit comes from the `.include`d PEX netlist instead.
- **`format="@name @pinlist @symname"`** makes the instance reference `@symname`, which resolves to `<CELL>_pex`, exactly the `.subckt` name the PEX flow writes.
- **The pin order** is what `sak-pin-reorder.py` reorders the extracted netlist to, so it has to be that of the cell symbol.

`PEX_MERGED_PINS` (default `IOVSS`) names the supply pins that the extraction does not report as ports of their own. `IOVSS` and `VSS` are separate nets in [chip_top.sv](rtl/chip_top.sv), in the LibreLane netlist `netlist/spice/chip_top.spice` and in the pin labels of the GDS, but both ground rings tap the p-substrate, so the flat Magic extraction sees one ground node and names it `VSS`. The extracted `.subckt` has no `IOVSS` port, and a PEX symbol that still carried the pin would fail the reorder with `[ERROR] Pin count mismatch`. Set the variable to an empty string for a cell whose supplies do stay separate: `make magic-pex PEX_MERGED_PINS=`.

[`scripts/prune_pex_symbol.py`](scripts/prune_pex_symbol.py) drops those pins and, for the same reason, every repeat of a pin name after the first: a `.subckt` port list holds one entry per net, so pads that share a supply share a port. Only the pin boxes go and every text label stays, so `<CELL>_pex.sym` still reads as the full pad ring while carrying exactly the pins the netlist has a port for.

`symbol-pex` runs automatically at the start of `klayout-pex` and `magic-pex`, so the symbol is rebuilt from the current `<CELL>.sym` before every extraction and cannot go stale when a pin is added, removed or renamed. Calling it by hand is only needed to refresh the symbol without re-running an extraction. Anything added to the generated file by hand is lost at the next extraction, so make the change in `<CELL>.sym` instead.

If `<CELL>.sym` does not exist, the target prints a note and does nothing, which leaves the PEX targets running without a pin reorder just as before. It fails only when `<CELL>.sym` declares neither `type=subcircuit` nor `type=primitive`.

The cell symbol `<CELL>.sym` that this one is derived from is a hand-drawn source file at the chip top-level, because its pins are the pad ring and their placement is part of the drawing. The digital macro has two further targets for its own cell symbol, `symbol-gl` to scaffold one from the ports of a freshly hardened design and `symbol-check-gl` to verify it on every build, see [Build the Xschem Symbol](macros/counter/README.md#build-the-xschem-symbol). They are macro targets only: they key on the `sim_pinname` property that the gate-level XSPICE flow needs, and `chip_top.sym` neither carries it nor has an XSPICE model to match.

> [!NOTE]
> Every symbol in this project also carries `spectre_format="@name ( @pinlist ) @symname"`. Xschem writes that line itself whenever a symbol is built from a schematic's pin list (key `a`, `make_sym.awk`), and it is read **only** by the Spectre netlister, which is also the one that drives VACASK (`xschem.tcl` configures `vacask "$N"` as the default simulator for `netlist_type spectre`). The SPICE netlister used for ngspice ignores it, so it has no effect on any target in this Makefile.
> Do not strip it: without it, instances of the symbol are **silently dropped** from a Spectre/VACASK netlist and the `subckt` line of the symbol itself comes out with an empty port list, with no warning at all.


### Check the Cell Symbol Against the Layout Netlist

Compares the pins of `schematic/xschem/<CELL>.sym` with the ports of the layout SPICE netlist `netlist/spice/<CELL>.spice`, which Magic extracts from the routed layout inside the LibreLane flow (`NGSPICE file created from chip_top.ext`) and `copy-netlist` brings into the tree:

```sh
make check-ports                  # check chip_top.sym against netlist/spice/chip_top.spice
make check-ports CELL=<cellname>  # check the symbol of another cell
```

The layout netlist is the one Magic extracts from the routed layout, so it is the pin list the chip really has, while `chip_top.sym` is hand-drawn. [`scripts/check_top_ports.py`](scripts/check_top_ports.py) reports two kinds of drift and fails the target on either of them:

- A netlist port with no symbol pin, for example a pad added in the RTL that never reached the drawing.
- A symbol pin with no netlist port, for example a pin whose name drifted apart from the RTL.

A pin name carried by several pads is reported and not rejected, since those pads are one net and therefore one port.

A 1-bit bus is reconciled first: Yosys flattens `input_PAD [0:0]` to the scalar `input_PAD`, which matches the symbol pin `input_PAD[0]`.

`check-ports` runs automatically after `symbol-pex` in `klayout-pex` and `magic-pex`, so the drift fails the build there instead of surfacing later as a pin count mismatch in the reorder. For a cell without a layout netlist the check prints a note and passes, which leaves the PEX targets for subcells running as before.


### Parasitic Extraction (PEX)

Runs parasitic extraction on the GDS layout in `layout/`. The extracted SPICE netlist is written to `netlist/pex/`.

The extracted SPICE filenames include the selected extraction mode:
- `klayout-pex` writes `netlist/pex/<CELL>_klayout_pex_<EXT_MODE>.spice`
- `magic-pex` writes `netlist/pex/<CELL>_magic_pex_<EXT_MODE>.spice`

The `EXT_MODE` parameter selects the extraction mode:
- `1` = C-decoupled (default)
- `2` = C-coupled
- `3` = full-RC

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
python3 scripts/check_pex_ports.py netlist/pex/chip_top_magic_pex_1.spice
python3 scripts/check_pex_ports.py -v netlist/pex/*.spice     # -v also prints the size of each subcircuit
```

**KLayout PEX** uses `sak-pex.sh -k`, which extracts with the 2.5D engine of `kpex`. Both come with the image from `2026.11` on (kpex 0.10.0):

```sh
make klayout-pex
make klayout-pex CELL=chip_top
make klayout-pex CELL=chip_top EXT_MODE=3
```

On top of the extraction the target does four things:

- It passes the CDL netlist of `klayout-lvs-netlist`, the reference netlist of the top-level LVS, as schematic (`sak-pex.sh -S`), so that kpex checks its own LVS netlist against the device classes and totals of the schematic. A mismatch fails the target in full-RC (`EXT_MODE=3`) and is only a warning in `EXT_MODE=1` and `2`. A cell without a schematic gets a dummy one.
- It keeps MIM and MOM capacitors as devices with their models (`--blackbox y`), which kpex would otherwise replace by the extracted capacitance of their plates.
- It reduces the full-RC netlist with TICER (`KPEX_REDUCE`, default `ticer`), which leaves far fewer elements and a faster simulation, and ngspice with `klu` can lose the operating point of an unreduced netlist (resistors below 1 mOhm).
- It ties the substrate port `sub!` of the 2.5D netlist to `PEX_SUB_NET` (default `VSS`, `sak-pex.sh -g`), as Magic ties the substrate to `VSS`, so the netlist keeps the pins of `<CELL>_pex.sym`.

The chip top-level has not been extracted with the 2.5D engine yet. `counter_top` alone takes 9 min in `EXT_MODE=2` and 50 min in full-RC, so plan a server for `chip_top`.

**Magic PEX** uses `sak-pex.sh`, which extracts the parasitics with Magic (C-decoupled, C-coupled, or full-RC):

```sh
make magic-pex
make magic-pex CELL=chip_top
make magic-pex CELL=chip_top EXT_MODE=3
```

In every `EXT_MODE`, `magic-pex` leaves each parasitic capacitor below `CTHRESH` (`sak-pex.sh -c`, in fF, default `0.01` = 10 aF) out of the netlist. `CTHRESH=0.001` keeps every capacitor Magic can resolve, since it writes smaller ones as `0`, and a larger value gives a smaller netlist, for example `make magic-pex CTHRESH=0.1`.

For full-RC extraction (`EXT_MODE=3`), `magic-pex` additionally exposes the three `extresist` tuning parameters of `sak-pex.sh`. They are ignored in `EXT_MODE=1`/`2`.

A full-RC extraction of a whole chip would produce a resistor network far too large to simulate, and most of it would be wires so short that their resistance does not matter. The three parameters are the filters Magic applies to keep only the part of the network that is worth having. They run in this order:

1. **`THRESHOLD`** (`-t`, in mOhm, default `10000` = 10 Ohm) decides **which nets are extracted at all**. Before doing any real work, Magic makes a quick end-to-end resistance guess for every net. The guess is deliberately pessimistic: it is an absolute worst case. Nets that stay below `THRESHOLD` even in that worst case cannot matter, so they are treated as ideal wires and skipped. This is the cheap first pass that removes the many short, low-resistance nets.
2. **`MINDELAY`** (`-y`, in ps, default `1`) decides **which of the extracted nets are kept**. Because the guess above overestimates, Magic re-checks each net once it has been properly extracted and discards its resistor network again if the RC delay it adds stays below `MINDELAY`. Setting `MINDELAY=0` switches the delay criterion off and applies `THRESHOLD` a second time instead, now against the accurately extracted resistance rather than the initial guess.
3. **`MINRES`** (`-r`, in mOhm, default `1000` = 1 Ohm) decides **how detailed the kept networks are**. Inside a net, neighbouring resistors below `MINRES` are merged as far as possible, which shrinks the network without changing its overall resistance much.

In short: `THRESHOLD` and `MINDELAY` control *how many* nets carry parasitic resistance, while `MINRES` controls *how finely* each of them is modelled. Raising all three gives a smaller netlist that simulates faster with less detail. Lowering them gives a more accurate but considerably larger one.

```sh
make magic-pex CELL=chip_top EXT_MODE=3 THRESHOLD=5000 MINRES=500 MINDELAY=2
```


### Verify a Specific Cell

Runs DRC, LVS, and PEX with KLayout and LVS and PEX with Magic for a specific cell (e.g. `chip_top`):

```sh
make klayout-verify CELL=chip_top
make magic-verify CELL=chip_top
```


### Verify Top Cell

Runs DRC, LVS, and PEX with KLayout and LVS and PEX with Magic for the top cell:

```sh
make klayout-verify
make magic-verify
```


### Via Redundancy and Current Density

DRC and LVS miss two failures that wear a chip out: a lone via that opens a net when it fails, and a wire or a via that carries more current than the process allows. Two checks look for them in the GDS. Both read the conductors and cuts the way the PDK's KLayout LVS deck derives them, and take the rules and current limits from the IHP process specification and layout rules, as the stack table `sak_tech.py` of IIC-OSIC-TOOLS records them.

**Via redundancy** (`sak-via-redundancy.py`) reports the cuts whose failure opens a net: a single via or contact that is the only connection between two parts of a net that both reach a device, a pad, a label of the top cell or a black-box pin. A lone via is legal and connected, so DRC and LVS pass it, but a void or an electromigration failure there opens the net. Parallel cuts (a via array, a contact column) and cuts to a stub without a terminal are not reported. Each reported cut gets a room test, whether the overlap of its two conductors holds a second cut by the size, space and enclosure rules. The check is a report and never stops a flow:

```sh
make check-via-redundancy
```

At the top level it checks the wiring of `chip_top`, with the via cells `VIA_*` that LibreLane writes. Every other cell is a black box, of which only the pin shapes stay: the macros run the check on themselves, and the IO cells, the IPs and the library cells are not the chip's own wiring. LibreLane routes signal nets with single vias, so most of the reported cuts are on signal nets. In a leaf cell (a cell without subcells, as library cells are) a pin is the whole metal its pin shape sits on, since the GDS pin shapes of IHP's standard cells cover only part of their LEF pins. Both checks name the black boxes that drop a connection the parent makes: a cell without pin shapes under a dangling cut, or parent metal on the metal of a black box placed at most 50 times (a macro) outside its pins. The outputs are `verification/via_redundancy/chip_top_logo_fill_via_redundancy.rpt` and the marker database `chip_top_logo_fill_via_redundancy.lyrdb` for the marker browser of KLayout.

**Current density** (`sak-current-density.py`) checks the time-averaged DC current of every wire and cut against the limits of the process for 11 years at 105 C, for example 2 mA per µm of width on Metal2 to Metal5 and 0.4 mA per Via1. No DRC deck checks electromigration. An element above its limit stops the flow:

```sh
make check-current-density
```

Each net is judged in three stages. A net whose total current is below what one contact carries (0.3 mA) passes without looking at the geometry. A net whose whole current fits through its narrowest wire and through every single cut passes the screen. Every other net gets a static resistive solve on a pixel mesh of its drawn metal, from its pads to its loads, and each wire cross-section and each via is held against its limit. Contacts and the diffusion and poly layers are not in the solve: the floor and the screen check the contacts, and a solved net counts the contacts its screen could not clear in a note of the report.

The currents come from the budget [`flow/current_density/chip_top.yaml`](flow/current_density/chip_top.yaml). It names the cells read only by their pin shapes, the current views of the macros and the loads of the core logic, the decap cells and the SRAM, and each load names where its number comes from. The decap cells leak 0.30 mA at the fast corner, which OpenSTA's power report counts in its Clock group, so the budget takes that group's leakage as a load of the decap cells. Its `ir_drop` entry limits the static IR drop at each load instance, the drop on `VDD` plus the rise on `VSS`, to 75 mV: 5 % of the 1.5 V core supply and half the margin to the slow STA corner at 1.35 V (see [doc/specifications.md](doc/specifications.md)). The nets of a limit are solved even when they pass the screen. Each macro writes its view with `make current-view` to `final/current/<macro>.yaml`: the average current into each pin per operating state, with a digest of the macro's GDS, so the check refuses a view that is older than the macro's layout. The outputs in `verification/current_density/` are the report and the marker database. The report has one row per net (current, verdict, stage, worst ratio and the source of the current), the elements above the limit and above half of it, the pads of the solved nets, the rated IO cell pins, the IR drop against its limits and at each load, and the pad nets that carry no current in the budget.

The report also answers whether the pads are enough. For each solved net it lists the current through each pad, including the uneven split between a pad close to the loads and one far from them, and the current at which the worst element between the pad opening and the far side of its IO cell, the bond pad's metal included, reaches its limit with all loads scaled, which is what that pad can deliver as the chip wires it, and the IR drop over that span. The IO cells are IHP's and the bond pad is a fixed IP, so a failing element there asks for another pad of the net, not for a wider wire. A net that passes at the floor or the screen passes at every pad, since no pad carries more than its net. IO cell pins with a published current rating are held against it. The analog pad `sg13g2_IOPadAnalog` is rated 27 mA on `pad` (`padbare` in [`rtl/chip_top.sv`](rtl/chip_top.sv), the pad metal itself) and 0.6 mA on `padres`, which reaches the pad through the series resistor of the secondary ESD protection (586.9 Ohm in the IO cell netlist, so 0.35 V at 0.6 mA). A net whose only connection off the chip is `padres` takes its current through that pin, and it fails with the hint to move it to `pad` above 0.6 mA, or above 0.4 mA when it enters `padres` on Metal3, since the cell takes that pin down to Metal2 through a single Via2. A `padres` on a net with its own pad or another source is not rated, as the current through the resistor is then not known. The supply pads have no published rating.

On this chip, the budget holds `VDD` and `VSS`, which carry 11.82 mA each, 8.42 mA of it for the two inverter macros biased at mid-supply and 2.93 mA for the SRAM. The power of the IO cells (1.18 mW at the fast corner of the LibreLane power report, most of it on `IOVDD`) is not in the budget yet. Both pass the solve, and the worst element is the Metal3 of the `VSS` bond pad at 1.8 mA, 0.22 of its limit. The one `VDD` pad could deliver about 500 mA before its IO cell reaches a limit, and the one `VSS` pad about 54 mA before the Metal3 of its bond pad does, so one pad each is plenty here. The static IR drop at the inverters is 9.9 mV on `VDD` and 16 mV on `VSS`, 26 mV of the 75 mV limit. Between the opening of the `VSS` pad and the far side of its IO cell the drop reaches 7.4 mV, against 0.94 mV on `VDD` with the same bond pad, about the difference between the two nets at the inverters. The check takes 3 to 20 minutes and 7 GB of memory on a laptop, most of it to read the IO cells with their devices, and the via redundancy check about 70 seconds and 2.5 GB. The via redundancy check reports 541 single cuts on the chip, all LibreLane signal vias without room for a second cut.

The check covers the DC average only. The PDK publishes no limit for RMS or peak currents. The macros check their own inside with `check-current-density` on their current view. A macro knows the currents of its pins, not of its devices, so a net that reaches a diffusion or a resistor or inductor body can carry the macro's whole supply current, and a net the screen cannot clear at that current stays unresolved, so its wiring is not checked, which a warning at the top of the report says. At the chip level a macro is a black box whose pin shapes are joined into one node per pin. Loads inside the IO cells are not modelled yet, so the report lists `IOVDD`, `IOVSS` and the signal pads as pad nets without a current.


### Packaging (Bondplan Generation)

Generates the bondplan fully automatically: the die placed in the package cavity, all bondwires, a pin table, and the filled EUROPRACTICE title block. Inputs are the final chip GDS (`layout/chip_top_logo_fill.gds.gz`) and the EUROPRACTICE package library, from which the QFN32 drawing sheet is extracted:

```sh
make bondplan                        # uses the default VERSION (1.0.0)
make bondplan VERSION=2.1.0          # stamp another version on the sheet
```

`TOP` (as `DESIGN_NAME`) and `VERSION` are passed to the flow and printed in the title block (`DIE: CHIP_TOP - V.1.0.0`), so the design name and the version number are maintained in the Makefile only.

The flow ([packaging/scripts/run_bondplan.py](packaging/scripts/run_bondplan.py)) is driven by [packaging/config.yaml](packaging/config.yaml), which holds the full package-pin-to-die-pad `PINOUT` in a LibreLane-style config format. `PINOUT` and `GUARDED_PINS` name the pads and package pins of this chip: when a change of the `NUM_*_PADS` in `rtl/chip_top.sv` removes a pad that `PINOUT` names, the run stops with `pinout requests 1 x pad '<pad>' but the die has 0`, and a new pad shows only in the `unbonded named pads` line of the log. It detects the die bondpads (`Passiv` openings and `TopMetal2.text` labels), places the die in the package cavity, draws the bondwires, bonds the ground only through the cavity (`EPAD_NETS`), and checks wire lengths, crossings, spacing, lead skew and analog guard clearances. Outputs:

- `packaging/layout/chip_top_bondplan.gds`: the bondplan GDS
- [packaging/result.md](packaging/result.md): bond report with summary and bond table
- `packaging/render/chip_top_bondplan_{white,black}.{png,svg}`: bonding diagram images

See [packaging/README.md](packaging/README.md) for the full flow documentation and configuration reference.

<p align="center">
  <a href="packaging/render/chip_top_bondplan_white.png">
    <img src="packaging/render/chip_top_bondplan_white.png" alt="Bonding diagram of the chip in a QFN32 package" width=70%>
  </a>
  <br>
  <em>Bonding diagram of the chip in a QFN32 package.</em>
</p>


### Build, Verify and Simulate All

Runs `build-all` first, then `lint-verilog`, the logic equivalence check `lec` of the chip netlist and `check-macro-xor`, followed by the minimum KLayout and the regular gdscheck DRC of the final `chip_top_logo_fill`, then the via redundancy and current density checks, then the top-level LVS of `chip_top_logo_fill` with KLayout and with Magic + Netgen, then the chip simulations (`sim-all`) and finally generates the bondplan (`bondplan`). A lint warning, a failed proof, a macro that differs from its own GDS, a violation in the DRC, a mismatch in the LVS or a current above its limit stops the flow, see [Lint the Chip RTL](#lint-the-chip-rtl), [Logic Equivalence Check (LEC)](#logic-equivalence-check-lec), [Check the Macros in the Chip GDS](#check-the-macros-in-the-chip-gds), [Design Rule Check (DRC)](#design-rule-check-drc), [Top-Level Layout Versus Schematic (LVS)](#top-level-layout-versus-schematic-lvs) and [Via Redundancy and Current Density](#via-redundancy-and-current-density):

```sh
make all
```


### Release

Copies the final top-level GDS with logo and fill structures from `layout/` to `release/v.<VERSION>/gds/` and writes its MD5 checksum beside it, copies the generated netlists into `release/v.<VERSION>/netlist/`, and copies the chip renders and the bonding diagram into `release/v.<VERSION>/img/`.

`chip_top_logo_fill.gds.gz.md5`, in the format of `md5sum`, is the checksum to name in a submission, and `cd release/v.<VERSION>/gds && md5sum -c chip_top_logo_fill.gds.gz.md5` checks a copy. The GDS carries the date it was written, so a rebuild changes the checksum even of an unchanged layout.

The following netlist folders are exported:

- `netlist/schematic` -> `release/v.<VERSION>/netlist/schematic`
- `netlist/pnl` -> `release/v.<VERSION>/netlist/pnl`
- `netlist/spice` -> `release/v.<VERSION>/netlist/spice`

> [!NOTE]
> `netlist/pex` is **not** copied by the `release` target. It holds the Magic-extracted top-level netlist (`chip_top_magic_pex_1.spice`, ~75 MB and ~533k lines even in the C-decoupled `EXT_MODE=1`). Since `release/` is committed to the repository, copying it would add those ~75 MB to every released version. The netlist stays available in `netlist/pex/`.

> [!NOTE]
> `netlist/schematic` holds the reference netlists of the top-level LVS, written by `klayout-lvs-netlist` and `magic-lvs-netlist`. `netlist/layout` stays empty: the top-level LVS keeps its extracted layout netlists next to its reports in `verification/lvs/`, rebuilds them on every run and does not commit them. The `release` target does not copy it, since `make clean` deletes the folder and no target writes it again.

The following chip renders are exported:

- `render/img/chip_top_black.png` -> `release/v.<VERSION>/img/chip_top_black.png`
- `render/img/chip_top_white.png` -> `release/v.<VERSION>/img/chip_top_white.png`
- `render/img/chip_top_black_TM2.png` -> `release/v.<VERSION>/img/chip_top_black_TM2.png`
- `render/img/chip_top_librelane.png` -> `release/v.<VERSION>/img/chip_top_librelane.png`

The bonding diagram is exported as well (see `make bondplan`):

- `packaging/render/chip_top_bondplan_black.png` -> `release/v.<VERSION>/img/chip_top_bondplan_black.png`
- `packaging/render/chip_top_bondplan_white.png` -> `release/v.<VERSION>/img/chip_top_bondplan_white.png`

Run with default version (`1.0.0`):

```sh
make release
```

Run with a custom version:

```sh
make release VERSION=2.1.0
```


### Regression

The `regression` target is the project's end-to-end smoke test for the [IIC-OSIC-TOOLS](https://github.com/iic-jku/IIC-OSIC-TOOLS) environment. Its goal is to exercise **every tool and flow** in the repository at least once with the **shortest possible runtime**. It is a tool/flow regression, not a design sign-off.

```sh
make regression
```

This target also runs automatically in continuous integration: the [`regression`](.github/workflows/regression.yml) GitHub Actions workflow runs `make regression` inside the `IIC-OSIC-TOOLS` container on every push to `main` (and on manual dispatch), and its status is shown by the *Regression* badge at the top of this README.

To keep the runtime low while still covering the full toolchain, the regression makes the following trade-offs:

- The counter macro is hardened with `librelane-magicdrc` (only **Magic DRC** enabled, the slower KLayout DRC is skipped). Netgen LVS still runs as part of the flow.
- The chip top-level runs `librelane-nodrc`, including the logo and the KLayout fill, so no DRC runs inside its flow, and the macros and IP blocks are DRC-checked individually beforehand. `copy-gds` then copies both GDS of the run into `layout/`, and `gdscheck-drc-regular` and `klayout-drc-minimum` check its `layout/chip_top_logo_fill.gds.gz`, so a PDK or tool update that breaks the top-level routing, the fill or a rule deck fails the regression. Run locally, `copy-gds` overwrites the committed chip GDS, as `copy-final` overwrites the counter views. On 4 CPUs the two DRC runs take about 4 min each. `klayout-drc-regular` is left out: it takes about 16 min and reports 209 recommended items at the pads, 169 `Pad.fR_*` in IHP's IO cells and 40 `Pad.d1R` at the bondpads.
- KLayout DRC (`sak-drc.sh`) is skipped inside the LibreLane runs, but is still exercised in the bondpad, RF pad and logo IP builds, in the inverter `klayout-verify` and on the chip GDS (`klayout-drc-minimum`).
- Magic DRC (`sak-drc.sh -m`) runs once, as `magic-drc` of the bondpad, which passes it, so a broken Magic fails the regression. gdscheck DRC (`sak-drc.sh -g`) runs in the bondpad, RF pad and logo IP builds and on the chip GDS (`gdscheck-drc-regular`).
- Only **one** logo IP (`sg13g2_ip__jku`) is regenerated. It is the only step that exercises the PNG to GDS script of the logo IPs. The other two logos (`sg13g2_ip__jku_names`, `sg13g2_ip__template_name`) use an identical toolchain and reuse their committed views.
- Exactly **one** CACE parameter set is run (the AC VDD sweep `ac_params`, no Monte Carlo). Swap `ac_params` for `ac_mc_params` / `ac_mm_params` in the target to also exercise the Monte Carlo flow.
- Exactly **one** Chipify case is run, the nominal corner of `inverter_corners.yaml` through its three testbenches (`--case 0`). It fails on a simulation error, not on a missed limit. It runs last, since Chipify 0.2.3 deletes `/dev/null` when it runs as root, as in CI, and the counter's LibreLane LVS reads `/dev/null` ([iic-jku/chipify#4](https://github.com/iic-jku/chipify/issues/4)).
- The via redundancy, current view and current density run on the inverter and the counter, and the via redundancy and current density on the chip GDS the run built, from the current views written by the same run. The chip current density check refuses a GDS whose copy of the counter or the inverter differs from the macro the same run built, which the chip of the regression always matches, since it integrates those macros.
- The top-level LVS runs last, on the chip the run built, as in `make all`: `copy-netlist` copies the netlists of the chip run into `netlist/`, and KLayout and Magic + Netgen check `chip_top_logo_fill`. Run locally, `copy-netlist` overwrites the committed chip netlists. The run times are in [Top-Level Layout Versus Schematic (LVS)](#top-level-layout-versus-schematic-lvs).

The regression runs bottom-up: first the inverter macro and the counter macro, then the top-level prerequisites (submodules, bondpad, RF pad, logo), the lint of the chip RTL, its AMS simulation and finally the chip top-level LibreLane run that integrates the freshly built macros and IP, followed by `copy-gds`, the XOR of each macro in the chip GDS it built against the macro's own GDS, the DRC of that chip GDS and the via redundancy and current density check of that GDS, then `copy-netlist`, the logic equivalence check (`lec`) and the top-level LVS of that chip. After the counter is hardened, `copy-final` copies its fresh `flow/final/` views into `macros/counter/final/`, so that the logic equivalence check (`lec`), the gate-level simulations (`sim-gl-cocotb`, `sim-gl-sdf-cocotb-overclock`, `sim-gl-sdf-cocotb`, `sim-gl-power-cocotb`) and the chip top-level integration use the freshly built outputs rather than the committed ones.

The following tools and flows are checked:

| Tool / flow | Where it is exercised |
| --- | --- |
| git submodules | `init-submodules` |
| KLayout scripting (bondpad generator), KLayout DRC, gdscheck DRC | `build-bondpad` |
| Magic DRC (`sak-drc.sh -m`) | bondpad `magic-drc` |
| KLayout generator with connectivity checks, KLayout LVS of a generated cell | `build-rfpad` |
| PNG to GDS logo generation, KLayout DRC, gdscheck DRC | `sg13g2_ip__jku all` (single logo) |
| Xschem + ngspice (analog simulation) | inverter `sim-xschem` (`inverter_tb_dc_vout`) |
| CACE (+ ngspice) | inverter CACE, single parameter set (`ac_params`) |
| Chipify (+ Xschem + ngspice) | inverter Chipify, single case (`inverter_corners.yaml --case 0`) |
| KLayout layout scripts with the PDK PCells (`klayout -b`) | inverter `klayout-script-all` |
| KLayout DRC (`sak-drc.sh`) + KLayout LVS (`sak-lvs.sh`) + KLayout PEX (`kpex`) | inverter `klayout-verify CELL=inverter_top` |
| Magic extract + Netgen LVS (`sak-lvs.sh`) + Magic PEX (`sak-pex.sh`) | inverter `magic-verify CELL=inverter_top` |
| Top-level LVS with KLayout and Magic + Netgen (`scripts/lvs_top.py` + `sak-lvs.sh -k` and `-m -H`) | `klayout-lvs` and `magic-lvs` of `chip_top_logo_fill`, on the GDS of the run, after `copy-netlist` |
| Magic LEF export + LIB + Verilog stub + `sak-render.py` render | inverter `build-top` |
| `sak-via-redundancy.py` | inverter, counter and chip `check-via-redundancy` |
| `sak-gds-xor.py` (each macro and IP block in the chip GDS against its own GDS) | chip `check-macro-xor` on the `chip_top_logo_fill.gds.gz` of the run, after `copy-gds` |
| `sak-current-density.py` (current views, check of a macro and of the chip) | inverter and counter `current-view`, inverter, counter and chip `check-current-density` |
| Verilator lint | counter `lint-verilog-all`, chip `lint-verilog` |
| Icarus Verilog (`iverilog`/`vvp`) | counter `sim-rtl-verilog` |
| cocotb (RTL + gate-level + timed gate-level with the SDF delays, and the check that they arrive) | counter `sim-rtl-cocotb`, `sim-gl-cocotb`, `sim-gl-sdf-cocotb`, `sim-gl-sdf-cocotb-overclock` |
| `fst2vcd` + OpenSTA power from the gate-level waveform (`read_vcd`, `report_power`) | counter `sim-gl-power-cocotb` |
| `verilog2sym.py` (Xschem symbol check) + Xschem + ngspice `d_cosim` with Icarus Verilog and Verilator (`vlnggen`), the RTL inside an analog testbench | counter `sim-rtl-xschem`, `sim-rtl-xschem SIM=verilator` |
| SpiceBind (cocotb with Icarus Verilog, coupled to ngspice) | chip `sim-ams-cocotb` |
| Yosys + nextpnr-ice40 + icepack (FPGA) | counter `build-fpga` |
| LibreLane (OpenROAD / Yosys / KLayout streamout / Netgen LVS) | counter `librelane-magicdrc`, chip `librelane-nodrc` |
| gdscheck DRC (`main` suite) + KLayout DRC (`precheck` level) of the whole chip | `gdscheck-drc-regular`, `klayout-drc-minimum` on the `chip_top_logo_fill.gds.gz` of the run, after `copy-gds` |
| Magic DRC (sign-off, run inside LibreLane) | counter `librelane-magicdrc` |
| EQY + yosys-slang (logic equivalence check of the netlist against the RTL) | counter `lec`, `lec-mutant`, chip `lec` |
| `verilog2sym.py` (Xschem symbol check) + `spi2xspice.py` + `sak-pin-reorder.py` (XSPICE model) | counter `generate-xspice` |
| Xschem gate-level | counter `sim-gl-xschem` |


### Clean

`make clean` deletes everything the chip top-level targets generate. The sources stay untouched: the RTL, the schematics, symbols and testbenches, the scripts, the LibreLane and packaging configurations, the current budget in `flow/current_density/`, the EUROPRACTICE package library `packaging/layout/EP_PACKAGES_08022018.gds`, and `render/blender/`. Deleted are:

- `flow/librelane/runs/` and `flow/final/` (LibreLane run directories and the saved views), and in `flow/eqy/` the `work/` folder and the links of `lec`
- `layout/` (`chip_top.gds.gz` and `chip_top_logo_fill.gds.gz`)
- `netlist/` (schematic, layout, PEX, PnL, NL and SPICE netlists, SPEF and SDC)
- `render/img/` (the chip renders)
- `verification/drc/`, `verification/lvs/`, `verification/via_redundancy/`, `verification/current_density/`, `verification/xor/` and `verification/reports/`
- `schematic/xschem/simulations/`, `testbenches/xschem/simulations/` and the `plot_simulations/` outputs (`data/`, `figures/`, `__pycache__/`)
- `testbenches/cocotb/sim_build/` and the `__pycache__` folders under `scripts/`, `packaging/scripts/`, `testbenches/cocotb/` and `flow/librelane/plugins/`
- the bondplan outputs in `packaging/` (`render/`, `result.md`, and in `layout/` the generated `chip_top_bondplan.gds`, `chip_top_logo_TM2.gds.gz` and the extracted package footprint `OP_QFN32_A4_FIT.gds`)

The macros under [`macros/`](macros/) and the IPs under [`ip/`](ip/) are left alone. `make clean-all` runs `clean` here and then `make clean` in every IP and macro:

```sh
make clean        # chip top-level only
make clean-all    # chip top-level, IPs and macros
```

[`release/`](release/) is never deleted, so published versions survive a clean. Every target recreates the folders it writes to, so a full rebuild from a clean tree is:

```sh
make clean-all
make all
```

> [!WARNING]
> Most of these outputs are committed in this repository, so `make clean` leaves a large deletion set in `git status`. Run `git restore .` to get the tracked ones back if you did not mean to remove them. The LibreLane run directories under `flow/librelane/runs/` are **not** tracked and cannot be restored that way.

> [!NOTE]
> The chip top-level testbench includes the counter XSPICE model `macros/counter/netlist/xspice/counter_top.xspice`, which `clean-all` removes. Run `make build-counter` (or the full `make all`) once before `make sim-gl-xschem`, otherwise the include fails.


## Plan the Pad Ring and the Floorplan with PREP-IC

[PREP-IC](https://github.com/iic-jku/prep-ic) plans the pad ring, the pinout, the die size and the early macro floorplan of a chip on the IHP PDKs, sky130A or gf180mcuD, in a GUI or from Python, before the first LibreLane run. It places the IO cells, reads the macros from their `final/lef/` folders, draws flylines from the macro pins to their pads, checks the plan, and exports the pin list, a drawing of the pad ring and the LibreLane files. [doc/prep-ic/chip_top.json](doc/prep-ic/chip_top.json) is this chip as a PREP-IC project.

<!-- template-only -->
<p align="center">
    <img src="tutorial/fig/prep_ic/chip_top_floorplan.png" alt="The floorplan of this chip in PREP-IC, with the pads, the macros at their config.yaml positions and the flylines from the macro pins to their pads" width=70%>
</p>
<!-- /template-only -->

```sh
pip install prep-ic                                  # Python 3.10 or newer, the container ships it from 2026.11 on
prep-ic doc/prep-ic/chip_top.json                    # open the project in the GUI, blocks until the window closes
prep-ic check doc/prep-ic/chip_top.json              # print the findings, exit code 1 if there are any
prep-ic export doc/prep-ic/chip_top.json --csv pins.csv --svg padframe.svg --librelane <folder>
```

The export writes all files or none but overwrites existing ones, so do not point it at `flow/librelane/`. This chip keeps its own `chip_top.sv` and `PAD_*` lists, because it brings both `padres` and `padbare` of each analog pad to the core, where the export connects one of them, and the export writes no PDN and no timing constraints. `[rfpad]` plans the RF pad of `ip/sg13g2_ip__rfpad_70x70`. A moved macro or a changed pad list therefore goes into the project, `flow/librelane/config.yaml` and `doc/` by hand.

<!-- template-only -->
The [tutorial](https://iic-jku.github.io/ihp-sg13g2-ams-chip-template/index.html#sec-prep-ic) shows how to use it, what it can do, and how to read the plan of this chip.

<p align="center">
    <img src="tutorial/fig/prep_ic/chip_top_gui.png" alt="This chip in the PREP-IC GUI, with the pad list of each side, the chip view, the stat tiles and the findings" width=100%>
</p>
<!-- /template-only -->


<!-- template-only -->
## Start a New Chip from This Template

This repository is itself the template for a new chip. Create your own repository from it (**Use this template** on GitHub, a fork or a copy) and name it `ihp-sg13g2-<name>` after the chip, so that `git clone` gives its folder the same name. Clone it and run in the IIC-OSIC-TOOLS container:

```sh
make project NAME=<name> DRY_RUN=1   # list the changes, touch nothing
make project NAME=<name>             # start the chip <name>
```

`NAME` is a lowercase letter followed by lowercase letters, digits or underscores, and it must not be the name of a macro or an IP. The target needs no PDK. It refuses to run in a git tree with uncommitted changes and in a checkout whose `origin` is this template, `FORCE=1` skips both checks. Every change is planned first, so a refused run leaves the tree untouched. Then the target:

1. Runs `make clean`, which deletes the committed outputs of the template chip. The macros and IPs keep their committed views, so the new chip builds without rebuilding them.
2. Removes what only makes sense in the template: `tutorial/`, `.github/workflows/quarto-publish.yml`, `doc/ihp-structure-proposals/`, `CITATION.cff`, the content of `release/`, and every block between `template-only` markers in this README, `AGENTS.md`, the `Makefile` and the configuration files. Figures that a remaining file still shows move to `doc/fig/`.
3. Renames `chip_top`, `chip_core` and `chip_logo` to `<name>_top`, `<name>_core` and `<name>_logo`, in file names and in file contents.
4. Gives this README a new header that records the template version, and deletes itself (`scripts/new_project.py` and the `project` target).
5. Checks that no old name, no link into a deleted path and no marker is left, runs `reuse lint` when it is installed, and lists what is left for you: the die area, the pad ring and the macro placements in [`flow/librelane/config.yaml`](flow/librelane/config.yaml), the `PINOUT` and `GUARDED_PINS` in [`packaging/config.yaml`](packaging/config.yaml), the loads of the current budget [`flow/current_density/chip_top.yaml`](flow/current_density/chip_top.yaml), the chip documentation in [`doc/`](doc/), and the `regression` target and the netlists in [`flow/lvs/config.yaml`](flow/lvs/config.yaml) once you replace the example macros. When the folder is not named `ihp-sg13g2-<name>`, the list also gives the steps to rename it together with the GitHub repository and `origin`.

Review the result, commit it and build the new chip:

```sh
git status             # undo: git reset --hard && git clean -fd
git add -A
git commit -m "started <name> from ihp-sg13g2-ams-chip-template"
make init-submodules   # the logo step of the flow needs flow/artistic
make build-top         # or make all, which also fetches it
```

The example macros and the logos stay, and three of the logos put the template's identity on the die: [`ip/sg13g2_ip__jku_names/`](ip/sg13g2_ip__jku_names/) draws the names of the template authors, [`ip/sg13g2_ip__template_name/`](ip/sg13g2_ip__template_name/) the text `SG13G2 TEMPLATE` in the bottom-left corner and `flow/logo/chip_logo_mono.png` the "AMS CHIP" artwork. Replace them, and the JKU logo in [`ip/sg13g2_ip__jku/`](ip/sg13g2_ip__jku/) where it does not apply, before a tapeout. The tutorial walks through the same steps in [Start Your Own Chip](https://iic-jku.github.io/ihp-sg13g2-ams-chip-template/index.html#sec-new-chip).

The two example macros are themselves templates for the two kinds of block. `make macro FROM=<macro> NAME=<name>` in [`macros/`](macros/) starts a new macro as a renamed copy of one of them, see [Start a New Macro from an Existing One](macros/README.md#start-a-new-macro-from-an-existing-one).


## Cite This Work

```
@software{2026_ams_chip_template,
	author = {Dorrer, Simon and Pretl, Harald},
	month = apr,
	year = {2026},
	title = {{GitHub Repository of an Open-Source Analog Mixed-Signal Chip Design Template for the ihp-sg13g2 Open-PDK}},
	url = {https://github.com/iic-jku/ihp-sg13g2-ams-chip-template},
	doi = {10.5281/zenodo.20129233}
}
```


## Acknowledgements

First, we would like to thank the open-source chip design community for its valuable input and constructive feedback. We especially thank:
- [Leo Moser](https://github.com/mole99), who initially started [template repositories](https://github.com/IHP-GmbH/ihp-sg13g2-librelane-template) based on the LibreLane flow.
- [Tim Edwards](https://github.com/RTimothyEdwards) for helping with Magic + Netgen LVS and PEX issues.
- [Krzysztof Herman](https://github.com/KrzysztofHerman) for discussions about the [directory structure](https://github.com/iic-jku/ihp-sg13g2-ams-chip-template/tree/main/doc/ihp-structure-proposals).

This project is funded by the JKU/SAL [IWS Lab](https://research.jku.at/de/projects/jku-lit-sal-intelligent-wireless-systems-lab-iws-lab/), a collaboration of [Johannes Kepler University](https://jku.at) and [Silicon Austria Labs](https://silicon-austria-labs.com).

<table width="100%">
  <tr>
    <td align="left" width="50%">
      <a href="https://iic.jku.at" target="_blank">
        <img src="tutorial/fig/funding/iic-jku.svg" alt="Johannes Kepler University: Institute for Integrated Circuits and Quantum Computing" width="94%"/>
      </a>
    </td>
    <td align="right" width="50%">
      <a href="https://silicon-austria-labs.com" target="_blank">
        <img src="tutorial/fig/funding/silicon-austria-labs-logo.svg" alt="Silicon Austria Labs" width="94%"/>
      </a>
    </td>
  </tr>
</table>

<!-- /template-only -->
## License

Licensed under the **Solderpad Hardware License v2.1**, see [`LICENSE`](LICENSE).
