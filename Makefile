# Top-level Makefile of an analog mixed-signal chip on the ihp-sg13g2 Open-PDK.
#
# SPDX-FileCopyrightText: 2026 Simon Dorrer and Harald Pretl
# Johannes Kepler University, Department for Integrated Circuits
# SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1
# ========================================================================

MAKEFILE_DIR := $(shell dirname $(realpath $(firstword $(MAKEFILE_LIST))))

# Newest run of the librelane targets: their RUN_<date>_<time> tags sort by time, a run with its own --run-tag is left out
# Override with: make copy-reports RUN_TAG=<run>
RUN_TAG ?= $(notdir $(lastword $(sort $(wildcard $(LIBRELANE_DIR)/runs/RUN_*))))

# Variables
TOP = chip_top

.DEFAULT_GOAL := help

# PDK Guard
# Override with: make <target> REQUIRED_PDK=<pdk>, an empty value skips the check
REQUIRED_PDK ?= ihp-sg13g2

# Goals that do not read the PDK
PDK_FREE_GOALS = help clean clean-all run-summary
# template-only
PDK_FREE_GOALS += project
# /template-only

ifneq ($(REQUIRED_PDK),)
ifneq ($(filter-out $(PDK_FREE_GOALS),$(or $(MAKECMDGOALS),$(.DEFAULT_GOAL))),)
ifneq ($(PDK),$(REQUIRED_PDK))
$(error PDK is "$(PDK)", but this chip needs "$(REQUIRED_PDK)". Run `sak-pdk $(REQUIRED_PDK)` in this shell and retry, or pass REQUIRED_PDK= to skip this check)
endif
endif
endif
# ========================================================================


# Cell name for verification targets (default: top-level cell)
# Override with: make <target> CELL=<cellname>
CELL ?= $(TOP)

# PEX mode (1 = C-decoupled, 2 = C-coupled, 3 = full-RC)
# Override with: make <target> EXT_MODE=<1|2|3>
EXT_MODE ?= 1

# capacitance threshold of magic-pex in fF, smaller capacitors are left out of the netlist (sak-pex.sh -c, used in every EXT_MODE, default: 0.01 = 10 aF)
# Override with: make <target> CTHRESH=<fF>
CTHRESH ?= 0.01

# full-RC extresist threshold in mOhm (sak-pex.sh -t, only used in EXT_MODE=3; default: 10000 = 10 Ohm)
# Override with: make <target> THRESHOLD=<mOhm>
THRESHOLD ?= 10000

# full-RC extresist minres in mOhm (sak-pex.sh -r, only used in EXT_MODE=3; default: 1000 = 1 Ohm)
# Override with: make <target> MINRES=<mOhm>
MINRES ?= 1000

# full-RC extresist mindelay in ps (sak-pex.sh -y, only used in EXT_MODE=3; default: 1; 0 = gate by resistance)
# Override with: make <target> MINDELAY=<ps>
MINDELAY ?= 1

# KLayout/gdscheck DRC level: precheck, macro, or regular (sak-drc.sh -l, only used by klayout-drc and gdscheck-drc; default: macro)
# Override with: make <target> DRC_LEVEL=<precheck|macro|regular>
DRC_LEVEL ?= macro

# gdscheck suite, replaces the one DRC_LEVEL selects (sak-drc.sh -s, only used by gdscheck-drc; default: empty = precheck runs precheck, macro core, regular main)
# Override with: make <target> GDSCHECK_SUITE=<precheck|core|main|density|antenna|recommended>
GDSCHECK_SUITE ?=

# gdscheck rule decks instead of a suite, comma-separated (sak-drc.sh -D, only used by gdscheck-drc, not together with GDSCHECK_SUITE; default: empty = run the suite)
# Override with: make <target> GDSCHECK_DECKS=<deck>[,<deck>...]
GDSCHECK_DECKS ?=

# Parallel DRC jobs, the KLayout processes and gdscheck threads (sak-drc.sh -j, used by the klayout-drc* and gdscheck-drc* targets; default: empty = 4 KLayout processes or fewer, gdscheck on every CPU)
# Override with: make <target> DRC_JOBS=<n>
DRC_JOBS ?=

# sak-drc.sh options for the three variables above, left out when empty so that the script defaults apply
_GDSCHECK_SUITE_OPT = $(if $(GDSCHECK_SUITE),-s "$(GDSCHECK_SUITE)")
_GDSCHECK_DECKS_OPT = $(if $(GDSCHECK_DECKS),-D "$(GDSCHECK_DECKS)")
_DRC_JOBS_OPT = $(if $(DRC_JOBS),-j $(DRC_JOBS))

# Supply pins that the flat PEX extraction merges into one node, they are dropped from the generated <CELL>_pex.sym so it matches the extracted netlist.
# IOVSS and VSS share the p-substrate, so a flat extraction reports one ground node named VSS and the PEX netlist carries no IOVSS port. Pads that repeat a pin name are dropped down to one pin the same way, only the pin boxes go and the labels stay.
# Override with: make <target> PEX_MERGED_PINS="<pin> <pin> ..."
PEX_MERGED_PINS ?= IOVSS

# Port net that klayout-pex ties the substrate port sub! of the kpex 2.5D netlist to (sak-pex.sh -g), as Magic ties the substrate to VSS. Empty keeps sub! as a port, which <CELL>_pex.sym does not have.
# Override with: make klayout-pex PEX_SUB_NET=<net>
PEX_SUB_NET ?= VSS

# Reduction of the full-RC netlist of klayout-pex (sak-pex.sh -R, only used in EXT_MODE=3; default: ticer): none, floating (merges the floating islands and removes the capacitor-only nodes) or ticer (floating plus TICER node elimination). TICER leaves fewer elements and a faster simulation, and ngspice with KLU can lose the operating point of an unreduced RC netlist (resistors below 1 mOhm).
# Override with: make klayout-pex KPEX_REDUCE=<none|floating|ticer>
KPEX_REDUCE ?= ticer

# Fill tool of ChipFinish.Fill in the LibreLane flow (used by the librelane* targets and add-logo-fill, default: klayout): klayout or magic (the KLayout or Magic filler of the PDK) or gdsfill
# Override with: make <target> FILLER=<klayout|magic|gdsfill>
FILLER ?= klayout

# Set the waveform viewer GTKWave or Surfer (default: gtkwave)
# Override with: make <target> WAVEFORM_VIEWER=<gtkwave|surfer>
WAVEFORM_VIEWER ?= gtkwave

# Version for release target
# Override with: make <target> VERSION=<version>
VERSION ?= 1.0.0

# Extra options for the sak-open.py file browser (e.g. --all to include build outputs)
# Override with: make open OPEN_ARGS=<options>
OPEN_ARGS ?=
# template-only

# Name of the new chip for the project target, DRY_RUN=1 only lists the changes, FORCE=1 skips the git checks
# Override with: make project NAME=<name> [DRY_RUN=1] [FORCE=1]
NAME ?=
DRY_RUN ?=
FORCE ?=
# /template-only

# Folder structure
XSCHEM_SCH_DIR  		:= schematic/xschem
XSCHEM_TB_DIR   		:= testbenches/xschem
COCOTB_DIR      		:= testbenches/cocotb
LAY_DIR         		:= layout
SCRIPTS_DIR     		:= scripts
SIM_PLOT_DIR    		:= testbenches/xschem/plot_simulations
RENDER_IMG_DIR  		:= render/img
SRC_DIR         		:= rtl
IP_DIR          		:= ip
MACROS_DIR      		:= macros
RELEASE_DIR     		:= release
NET_SCH_DIR     		:= netlist/schematic
NET_LAY_DIR     		:= netlist/layout
NET_PEX_DIR     		:= netlist/pex
NET_PNL_DIR     		:= netlist/pnl
NET_NL_DIR      		:= netlist/nl
NET_SPICE_DIR   		:= netlist/spice
NET_SPEF_DIR    		:= netlist/spef
NET_SDC_DIR     		:= netlist/sdc
PACKAGING_DIR   		:= packaging
PACKAGING_RENDER_DIR	:= packaging/render
# Package footprint GDS generated by run_bondplan.py, name taken from packaging/config.yaml
PACKAGE_NAME    		:= $(shell sed -n 's/^PACKAGE_NAME:[[:space:]]*//p' packaging/config.yaml)
LVS_RPT_DIR     		:= verification/lvs
DRC_RPT_DIR     		:= verification/drc
VIA_RPT_DIR     		:= verification/via_redundancy
CURRENT_RPT_DIR 		:= verification/current_density
XOR_RPT_DIR     		:= verification/xor
REPORT_DIR      		:= verification/reports
LIBRELANE_DIR   		:= flow/librelane
CURRENT_DIR     		:= flow/current_density
FLOW_FINAL_DIR  		:= flow/final

# LibreLane loads the chip finishing steps ChipFinish.Logo and ChipFinish.Fill as a plugin from PYTHONPATH
LIBRELANE = PYTHONPATH="$(MAKEFILE_DIR)/$(LIBRELANE_DIR)/plugins$${PYTHONPATH:+:$$PYTHONPATH}" librelane $(LIBRELANE_DIR)/config.yaml --pdk ${PDK} --pdk-root ${PDK_ROOT} --manual-pdk

# Pad and macro Verilog views the lint and render-rtl need beside rtl/
PAD_VERILOG     		:= $(PDK_ROOT)/$(PDK)/libs.ref/sg13g2_io/verilog/sg13g2_io.v
SRAM_VERILOG    		:= $(PDK_ROOT)/$(PDK)/libs.ref/sg13g2_sram/verilog/RM_IHPSG13_1P_1024x32_c2_bm_bist.v \
	$(PDK_ROOT)/$(PDK)/libs.ref/sg13g2_sram/verilog/RM_IHPSG13_1P_core_behavioral_bm_bist.v
LINT_VERILOG_FILES		:= $(SRC_DIR)/chip_top.sv $(SRC_DIR)/chip_core.sv \
	$(MACROS_DIR)/counter/final/vh/counter_top.vh $(MACROS_DIR)/inverter/final/vh/inverter_top.vh \
	$(IP_DIR)/sg13g2_ip__jku/final/vh/sg13g2_ip__jku.vh $(IP_DIR)/sg13g2_ip__jku_names/final/vh/sg13g2_ip__jku_names.vh \
	$(IP_DIR)/sg13g2_ip__template_name/final/vh/sg13g2_ip__template_name.vh $(SRAM_VERILOG)


# Help Target
help: ## Show this help message
	@echo 'Usage: make <target> [CELL=<cellname>] [EXT_MODE=<1|2|3>] [CTHRESH=<fF>] [THRESHOLD=<mOhm>] [MINRES=<mOhm>] [MINDELAY=<ps>] [DRC_LEVEL=<precheck|macro|regular>] [GDSCHECK_SUITE=<suite>|GDSCHECK_DECKS=<decks>] [DRC_JOBS=<n>] [PEX_MERGED_PINS="<pin> ..."] [KPEX_REDUCE=<none|floating|ticer>] [PEX_SUB_NET=<net>] [WAVEFORM_VIEWER=<gtkwave|surfer>] [FILLER=<klayout|magic|gdsfill>] [TB=<testbenchname>] [SCRIPT=<scriptname>] [VERSION=<version>] [OPEN_ARGS=<options>]'
	@echo ''
	@echo 'Available targets:'
	@grep -E '^[a-zA-Z0-9_.-]+:.*## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*## "}; {printf "  %-20s %s\n", $$1, $$2}'
	@echo ''
	@echo 'CELL defaults to $(TOP). The LVS targets, and with them klayout-verify and magic-verify, take $(TOP) or $(TOP)_logo_fill.'
	@echo 'EXT_MODE defaults to 1 (C-decoupled). 2=C-coupled, 3=full-RC.'
	@echo 'CTHRESH is the capacitance threshold of magic-pex in fF in every EXT_MODE, smaller capacitors are left out of the netlist (default 0.01 = 10 aF).'
	@echo 'THRESHOLD/MINRES/MINDELAY are full-RC (EXT_MODE=3) extresist settings for magic-pex (defaults 10000 mOhm / 1000 mOhm / 1 ps).'
	@echo 'DRC_LEVEL defaults to macro. Sets the DRC level for klayout-drc and gdscheck-drc (precheck|macro|regular).'
	@echo 'GDSCHECK_SUITE replaces the gdscheck suite of DRC_LEVEL for gdscheck-drc (precheck|core|main|density|antenna|recommended).'
	@echo 'GDSCHECK_DECKS runs gdscheck rule decks instead of a suite, comma-separated (e.g. activ,gatpoly).'
	@echo 'DRC_JOBS caps the KLayout DRC processes and sets the gdscheck threads (default: 4 KLayout processes or fewer, gdscheck on every CPU).'
	@echo 'PEX_MERGED_PINS defaults to IOVSS. Lists the supply pins that the flat extraction merges, they are dropped from the generated PEX symbol.'
	@echo 'PEX_SUB_NET defaults to VSS. The port net that klayout-pex ties the substrate port sub! of the kpex 2.5D netlist to (empty keeps sub! as a port).'
	@echo 'KPEX_REDUCE defaults to ticer. Sets the RC network reduction of klayout-pex in EXT_MODE=3 (none|floating|ticer).'
	@echo 'WAVEFORM_VIEWER defaults to gtkwave. Use surfer to launch Surfer instead.'
	@echo 'FILLER defaults to klayout. Sets the fill tool of the LibreLane flow and add-logo-fill (klayout|magic|gdsfill).'
	@echo 'TB selects the Xschem testbench for sim-gl-xschem (default: <CELL>_tb_tran).'
	@echo 'SCRIPT selects the plotting script for sim-view-xschem (default: plot_<CELL>).'
	@echo 'VERSION defaults to $(VERSION). Used by the release target.'
	@echo 'OPEN_ARGS passes extra options to sak-open.py for the open target (e.g. --all).'
	@echo 'LEC_NETLIST selects the unpowered netlist for lec (default: $(NET_NL_DIR)/$(TOP).nl.v).'
	@echo 'REQUIRED_PDK defaults to $(REQUIRED_PDK). Every target except help, clean, clean-all and run-summary aborts if $$PDK differs.'
# template-only
	@echo 'NAME names the new chip for the project target, which needs no PDK either: a lowercase letter followed by lowercase letters, digits or underscores.'
# /template-only
.PHONY: help
# ================================================================================================


# Open Target
open: ## Open the design files of this folder in the sak-open.py file browser (needs the VNC/X11 desktop)
	sak-open.py $(OPEN_ARGS) .
.PHONY: open
# ================================================================================================


# Git Submodule Target
init-submodules: ## Initialize and update git submodules (e.g. flow/artistic)
	git -C $(MAKEFILE_DIR) -c safe.directory='*' submodule update --init
.PHONY: init-submodules
# ================================================================================================


# Lint Target
lint-verilog: ## Lint the chip RTL with Verilator against the IO cells, the SRAM model and the macro stubs, with and without the power pins
	bb=$$(mktemp --suffix=_bb.v) && trap 'rm -f '"$$bb" EXIT && \
	yosys -q -p "read_verilog -lib $(PAD_VERILOG); write_verilog -blackboxes $$bb" && \
	verilator --lint-only -Wall --top-module $(TOP) -DUSE_POWER_PINS $(SRC_DIR)/lint_waivers.vlt $(LINT_VERILOG_FILES) $$bb && \
	verilator --lint-only -Wall -Wno-PINMISSING --top-module $(TOP) $(SRC_DIR)/lint_waivers.vlt $(LINT_VERILOG_FILES) $$bb
.PHONY: lint-verilog
# ================================================================================================


# Simulation Targets
# Testbench for the Xschem simulation targets (default: <CELL>_tb_tran)
# Override with: make <target> TB=<testbenchname>
TB ?= $(CELL)_tb_tran
# Plotting script for sim-view-xschem (default: plot_<CELL>)
# Override with: make <target> SCRIPT=<scriptname>
SCRIPT ?= plot_$(CELL)

sim-rtl-cocotb: ## Run RTL simulation of CELL cell with cocotb (usage: make sim-rtl-cocotb [CELL=<cellname>])
	cd $(COCOTB_DIR) && python3 $(CELL)_tb.py
.PHONY: sim-rtl-cocotb

sim-gl-cocotb: ## Run gate-level simulation of CELL cell with cocotb (usage: make sim-gl-cocotb [CELL=<cellname>])
	cd $(COCOTB_DIR) && GL=1 python3 $(CELL)_tb.py
.PHONY: sim-gl-cocotb

# Inputs of sim-gl-power-cocotb at DEFAULT_CORNER of flow/librelane/config.yaml (nom_typ_1p50V_25C): the Liberty files that LibreLane reads for the standard cells, the IO cells and the SRAM, the netlists of the macros with a netlist and of the chip, the SPEF of each such macro by cell name, and the chip SPEF and SDC of copy-netlist
POWER_LIBS := \
	$(PDK_ROOT)/$(PDK)/libs.ref/sg13g2_stdcell/lib/sg13g2_stdcell_typ_1p50V_25C.lib.gz \
	$(PDK_ROOT)/$(PDK)/libs.ref/sg13g2_io/lib/sg13g2_io_typ_1p5V_3p3V_25C.lib.gz \
	$(PDK_ROOT)/$(PDK)/libs.ref/sg13g2_sram/lib/RM_IHPSG13_1P_1024x32_c2_bm_bist_fast_1p32V_m55C.lib.gz
POWER_NETLISTS    := $(MACROS_DIR)/counter/final/nl/counter_top.nl.v $(NET_NL_DIR)/$(TOP).nl.v
POWER_MACRO_SPEFS := counter_top $(MACROS_DIR)/counter/final/spef/nom/counter_top.nom.spef
POWER_SPEF        := $(NET_SPEF_DIR)/$(TOP).nom.spef
POWER_SDC         := $(NET_SDC_DIR)/$(TOP).sdc
POWER_RPT         := $(REPORT_DIR)/sim_gl_power_cocotb.rpt
# A bench that simulates a wrapper around TOP names the wrapper in COCOTB_WAVE_TOP, which names the waveform file, and the path of TOP in it in POWER_SCOPE
# Override with: make <target> COCOTB_WAVE_TOP=<wrapper> POWER_SCOPE=<wrapper>/<instance of TOP>
COCOTB_WAVE_TOP   := $(TOP)
POWER_SCOPE       := $(TOP)
# The waveform that sim-view-cocotb opens, the one of COCOTB_WAVE_TOP for CELL=TOP
_COCOTB_FST       = $(COCOTB_DIR)/sim_build/$(if $(filter $(TOP),$(CELL)),$(COCOTB_WAVE_TOP),$(CELL)).fst

sim-gl-power-cocotb: ## Estimate the power of the chip with OpenSTA from the switching activity of the gate-level cocotb simulation
	@if [ ! -f $(POWER_SDC) ]; then \
		echo "No SDC $(POWER_SDC) found. Run 'make build-top' (or 'make copy-netlist') first."; \
		exit 1; \
	fi
# No waveform of an earlier run: fst2vcd fails when the simulation writes another file than COCOTB_WAVE_TOP names
	rm -f $(COCOTB_DIR)/sim_build/$(COCOTB_WAVE_TOP).fst $(COCOTB_DIR)/sim_build/$(COCOTB_WAVE_TOP).vcd
	$(MAKE) sim-gl-cocotb CELL=$(TOP)
	fst2vcd -f $(COCOTB_DIR)/sim_build/$(COCOTB_WAVE_TOP).fst -o $(COCOTB_DIR)/sim_build/$(COCOTB_WAVE_TOP).vcd
	mkdir -p $(REPORT_DIR)
	POWER_TOP=$(TOP) POWER_SCOPE=$(POWER_SCOPE) POWER_LIBS="$(POWER_LIBS)" POWER_NETLISTS="$(POWER_NETLISTS)" POWER_MACRO_SPEFS="$(POWER_MACRO_SPEFS)" \
	POWER_SPEF=$(POWER_SPEF) POWER_SDC=$(POWER_SDC) POWER_VCD=$(COCOTB_DIR)/sim_build/$(COCOTB_WAVE_TOP).vcd POWER_RPT=$(POWER_RPT) \
		sta -no_init -no_splash -exit $(SCRIPTS_DIR)/sim_gl_power.tcl
	cat $(POWER_RPT)
.PHONY: sim-gl-power-cocotb

sim-view-cocotb: ## View CELL cell cocotb simulation waveforms (usage: make sim-view-cocotb [CELL=<cellname>] [WAVEFORM_VIEWER=<gtkwave|surfer>])
	@if [ "$(WAVEFORM_VIEWER)" = "gtkwave" ]; then \
		$(WAVEFORM_VIEWER) $(_COCOTB_FST) $(COCOTB_DIR)/$(CELL)_tb.gtkw; \
	elif [ "$(WAVEFORM_VIEWER)" = "surfer" ]; then \
		$(WAVEFORM_VIEWER) -s $(COCOTB_DIR)/$(CELL)_tb.surf.ron $(_COCOTB_FST); \
	else \
		$(WAVEFORM_VIEWER) $(_COCOTB_FST); \
	fi
.PHONY: sim-view-cocotb

sim-gl-xschem: ## Run gate-level simulation of CELL cell with Xschem in batch mode (usage: make sim-gl-xschem [CELL=<cellname>] [TB=<testbenchname>])
	mkdir -p $(XSCHEM_TB_DIR)/simulations
	mkdir -p $(SIM_PLOT_DIR)/data
	rm -f $(XSCHEM_TB_DIR)/simulations/$(TB).spice
	cd $(XSCHEM_TB_DIR) && xschem -r -x -q --rcfile xschemrc --command ' \
		xschem set netlist_type spice; \
		set netlist_dir $(abspath $(XSCHEM_TB_DIR)/simulations); \
		xschem save; \
		write_data [save_params] $(abspath $(XSCHEM_TB_DIR)/simulations)/$(TB).save; \
		xschem netlist \
	' $(TB).sch
	test -s $(XSCHEM_TB_DIR)/simulations/$(TB).spice
	cd $(XSCHEM_TB_DIR)/simulations && ngspice -b $(TB).spice
.PHONY: sim-gl-xschem

sim-view-xschem: ## Plot Xschem simulation results (usage: make sim-view-xschem [SCRIPT=<scriptname>])
	SHOW_PLOTS=1 python3 $(SIM_PLOT_DIR)/$(SCRIPT).py
.PHONY: sim-view-xschem

sim-all: ## Simulate the chip (RTL/GL cocotb + GL cocotb power + GL Xschem)
	$(MAKE) sim-rtl-cocotb
	$(MAKE) sim-gl-cocotb
	$(MAKE) sim-gl-power-cocotb
	$(MAKE) sim-gl-xschem
.PHONY: sim-all
# ================================================================================================


# LibreLane Targets
librelane: ## Run LibreLane with Magic and KLayout DRC checks
	$(LIBRELANE) -c CHIP_FINISH_FILLER=$(FILLER) --save-views-to $(FLOW_FINAL_DIR)/
.PHONY: librelane

librelane-nodrc: ## Run LibreLane without DRC checks
	$(LIBRELANE) -c CHIP_FINISH_FILLER=$(FILLER) --save-views-to $(FLOW_FINAL_DIR)/ --skip KLayout.DRC --skip Magic.DRC --skip KLayout.Antenna
.PHONY: librelane-nodrc

librelane-magicdrc: ## Run LibreLane with only Magic DRC checks
	$(LIBRELANE) -c CHIP_FINISH_FILLER=$(FILLER) --save-views-to $(FLOW_FINAL_DIR)/ --skip KLayout.DRC
.PHONY: librelane-magicdrc

librelane-klayoutdrc: ## Run LibreLane with only KLayout DRC checks
	$(LIBRELANE) -c CHIP_FINISH_FILLER=$(FILLER) --save-views-to $(FLOW_FINAL_DIR)/ --skip Magic.DRC
.PHONY: librelane-klayoutdrc

librelane-synth: ## Run LibreLane up to synthesis and its checks (lint, Yosys, unmapped cells), a quick check of the RTL
	$(LIBRELANE) --to Checker.YosysSynthChecks
.PHONY: librelane-synth

librelane-openroad: ## Open the last LibreLane run in OpenROAD GUI
	$(LIBRELANE) --last-run --flow OpenInOpenROAD
.PHONY: librelane-openroad

librelane-klayout: ## Open the last LibreLane run in KLayout
	$(LIBRELANE) --last-run --flow OpenInKLayout
.PHONY: librelane-klayout
# ================================================================================================


# Copy Targets
# What copy-reports writes, and the summary and the manifest of the same run: removed first, once the run has its final metrics, so that a copy that stops leaves no report of an earlier run
_RUN_REPORTS := yosys_synth_check.rpt yosys_pre_techmap.rpt yosys_post_dff.rpt stat.rpt antenna_violations.rpt antenna_summary.rpt stapostpnr_summary.rpt stapostpnr_*_power.rpt irdrop.rpt drc.magic.rpt drc.klayout.json lvs.netgen.rpt manufacturability.rpt metrics.json metrics.csv run_summary.txt manifest.txt

copy-reports: ## Copy yosys, antenna, STA, power, IR-drop, DRC, LVS and manufacturability reports and the metrics of the last LibreLane run to verification/reports/, a DRC report only from a run with its step
	@test -f $(LIBRELANE_DIR)/runs/${RUN_TAG}/final/metrics.json || { echo "No complete LibreLane run in $(LIBRELANE_DIR)/runs/${RUN_TAG}, nothing copied."; exit 1; }
	mkdir -p $(REPORT_DIR)/
	rm -f $(addprefix $(REPORT_DIR)/,$(_RUN_REPORTS))
	cp $(LIBRELANE_DIR)/runs/${RUN_TAG}/*-yosys-synthesis/reports/pre_synth_chk.rpt $(REPORT_DIR)/yosys_synth_check.rpt
	cp $(LIBRELANE_DIR)/runs/${RUN_TAG}/*-yosys-synthesis/reports/pre_techmap.rpt $(REPORT_DIR)/yosys_pre_techmap.rpt
	cp $(LIBRELANE_DIR)/runs/${RUN_TAG}/*-yosys-synthesis/reports/post_dff.rpt $(REPORT_DIR)/yosys_post_dff.rpt
	cp $(LIBRELANE_DIR)/runs/${RUN_TAG}/*-yosys-synthesis/reports/stat.rpt $(REPORT_DIR)/stat.rpt
	cp $(LIBRELANE_DIR)/runs/${RUN_TAG}/*-openroad-checkantennas-1/reports/antenna.rpt $(REPORT_DIR)/antenna_violations.rpt
	cp $(LIBRELANE_DIR)/runs/${RUN_TAG}/*-openroad-checkantennas-1/reports/antenna_summary.rpt $(REPORT_DIR)/antenna_summary.rpt
	cp $(LIBRELANE_DIR)/runs/${RUN_TAG}/*-openroad-stapostpnr/summary.rpt $(REPORT_DIR)/stapostpnr_summary.rpt
	cp $(LIBRELANE_DIR)/runs/${RUN_TAG}/*-openroad-stapostpnr/nom_fast_1p32V_m40C/power.rpt $(REPORT_DIR)/stapostpnr_nom_fast_1p32V_m40C_power.rpt
	cp $(LIBRELANE_DIR)/runs/${RUN_TAG}/*-openroad-stapostpnr/nom_fast_1p65V_m40C/power.rpt $(REPORT_DIR)/stapostpnr_nom_fast_1p65V_m40C_power.rpt
	cp $(LIBRELANE_DIR)/runs/${RUN_TAG}/*-openroad-stapostpnr/nom_slow_1p08V_125C/power.rpt $(REPORT_DIR)/stapostpnr_nom_slow_1p08V_125C_power.rpt
	cp $(LIBRELANE_DIR)/runs/${RUN_TAG}/*-openroad-stapostpnr/nom_slow_1p35V_125C/power.rpt $(REPORT_DIR)/stapostpnr_nom_slow_1p35V_125C_power.rpt
	cp $(LIBRELANE_DIR)/runs/${RUN_TAG}/*-openroad-stapostpnr/nom_typ_1p20V_25C/power.rpt $(REPORT_DIR)/stapostpnr_nom_typ_1p20V_25C_power.rpt
	cp $(LIBRELANE_DIR)/runs/${RUN_TAG}/*-openroad-stapostpnr/nom_typ_1p50V_25C/power.rpt $(REPORT_DIR)/stapostpnr_nom_typ_1p50V_25C_power.rpt
	cp $(LIBRELANE_DIR)/runs/${RUN_TAG}/*-openroad-irdropreport/irdrop.rpt $(REPORT_DIR)/irdrop.rpt
# A DRC report only from a run with its DRC step: librelane-nodrc has neither, librelane-magicdrc no KLayout DRC
	$(if $(wildcard $(LIBRELANE_DIR)/runs/${RUN_TAG}/*-magic-drc/reports/drc.magic.rpt),cp $(LIBRELANE_DIR)/runs/${RUN_TAG}/*-magic-drc/reports/drc.magic.rpt $(REPORT_DIR)/drc.magic.rpt)
	$(if $(wildcard $(LIBRELANE_DIR)/runs/${RUN_TAG}/*-klayout-drc/reports/drc.klayout.json),cp $(LIBRELANE_DIR)/runs/${RUN_TAG}/*-klayout-drc/reports/drc.klayout.json $(REPORT_DIR)/drc.klayout.json)
	cp $(LIBRELANE_DIR)/runs/${RUN_TAG}/*-netgen-lvs/reports/lvs.netgen.rpt $(REPORT_DIR)/lvs.netgen.rpt
	cp $(LIBRELANE_DIR)/runs/${RUN_TAG}/*-misc-reportmanufacturability/manufacturability.rpt $(REPORT_DIR)/manufacturability.rpt
	cp $(LIBRELANE_DIR)/runs/${RUN_TAG}/final/metrics.json $(REPORT_DIR)/metrics.json
	cp $(LIBRELANE_DIR)/runs/${RUN_TAG}/final/metrics.csv $(REPORT_DIR)/metrics.csv
.PHONY: copy-reports

# Sources of the chip run whose changes the sources line of manifest.txt flags
MANIFEST_SOURCES := Makefile $(SRC_DIR) flow

manifest: ## Record the image tag, the PDK commit, the LibreLane version and the git commit of the chip run in verification/reports/manifest.txt
	mkdir -p $(REPORT_DIR)/
	@commit=$$(git rev-parse HEAD) || commit=unknown; \
	if ! changes=$$(git status --porcelain -- $(MANIFEST_SOURCES)); then sources=unknown; \
	elif [ -n "$$changes" ]; then sources="uncommitted changes"; else sources=committed; fi; \
	{ echo "image: $${IIC_OSIC_TOOLS_VERSION:-unknown}"; \
	  echo "pdk: $(PDK) $$(cat $(PDK_ROOT)/$(PDK)/COMMIT || echo unknown)"; \
	  echo "librelane: $$(python3 -c 'import librelane; print(librelane.__version__)')"; \
	  echo "git: $$commit"; \
	  echo "sources: $$sources"; \
	} > $(REPORT_DIR)/manifest.txt
	cat $(REPORT_DIR)/manifest.txt
.PHONY: manifest

# The pins above the maximum slew and capacitance in the worst corner. LibreLane and sak-run-summary.py do not fail on them, so the summary only shows the counts.
_ELECTRICAL_COUNTS := "Warnings (worst corner): max_slew \(.design__max_slew_violation__count // "-"), max_cap \(.design__max_cap_violation__count // "-")"

run-summary: ## Summarize the last LibreLane run (timing, checks, area, step run times, max slew and max cap counts) in verification/reports/run_summary.txt with sak-run-summary.py, fails on a finding
	mkdir -p $(REPORT_DIR)/
	sak-run-summary.py --max 0 $(LIBRELANE_DIR)/runs/${RUN_TAG} > $(REPORT_DIR)/run_summary.txt; status=$$?; \
	metrics=$(LIBRELANE_DIR)/runs/${RUN_TAG}/final/metrics.json; \
	if [ -f "$$metrics" ]; then jq -r '$(_ELECTRICAL_COUNTS)' "$$metrics" >> $(REPORT_DIR)/run_summary.txt; fi; \
	cat $(REPORT_DIR)/run_summary.txt; exit $$status
.PHONY: run-summary

copy-gds: ## Copy and compress both GDS from the last LibreLane run to layout/ (without and with logo & filler)
	rm -f $(LAY_DIR)/$(TOP).gds.gz $(LAY_DIR)/$(TOP)_logo_fill.gds.gz
	mkdir -p $(LAY_DIR)/
	cp -r $(FLOW_FINAL_DIR)/gds/$(TOP).gds $(LAY_DIR)/$(TOP).gds
	cp -r $(FLOW_FINAL_DIR)/gds/$(TOP)_logo_fill.gds $(LAY_DIR)/$(TOP)_logo_fill.gds
	gzip -n $(LAY_DIR)/$(TOP).gds $(LAY_DIR)/$(TOP)_logo_fill.gds
.PHONY: copy-gds

copy-netlist: ## Copy final spice, pnl and nl netlists, the nominal SPEF and the SDC from the last LibreLane run to netlist/
	rm -rf $(NET_SPICE_DIR)/
	mkdir -p $(NET_SPICE_DIR)/
	cp -r $(FLOW_FINAL_DIR)/spice/$(TOP).spice $(NET_SPICE_DIR)/$(TOP).spice

	rm -rf $(NET_PNL_DIR)/
	mkdir -p $(NET_PNL_DIR)/
	cp -r $(FLOW_FINAL_DIR)/pnl/$(TOP).pnl.v $(NET_PNL_DIR)/$(TOP).pnl.v

	rm -rf $(NET_NL_DIR)/
	mkdir -p $(NET_NL_DIR)/
	cp -r $(FLOW_FINAL_DIR)/nl/$(TOP).nl.v $(NET_NL_DIR)/$(TOP).nl.v

	rm -rf $(NET_SPEF_DIR)/
	mkdir -p $(NET_SPEF_DIR)/
	cp -r $(FLOW_FINAL_DIR)/spef/nom/$(TOP).nom.spef $(NET_SPEF_DIR)/$(TOP).nom.spef

	rm -rf $(NET_SDC_DIR)/
	mkdir -p $(NET_SDC_DIR)/
	cp -r $(FLOW_FINAL_DIR)/sdc/$(TOP).sdc $(NET_SDC_DIR)/$(TOP).sdc
.PHONY: copy-netlist

copy-render: ## Copy chip render from the last LibreLane run (no logo & fillers) to render/img/
	mkdir -p $(RENDER_IMG_DIR)/
	cp -r $(FLOW_FINAL_DIR)/render/$(TOP).png $(RENDER_IMG_DIR)/$(TOP)_librelane.png
.PHONY: copy-render
# ================================================================================================


# Render Targets
render-gds: ## Render images from the final GDS (with logo and filler) using sak-render.py
	mkdir -p $(RENDER_IMG_DIR)/
	sak-render.py -t ihp-sg13g2 -w 2048 -s 4 -o $(RENDER_IMG_DIR)/$(TOP) $(LAY_DIR)/$(TOP)_logo_fill.gds.gz
	sak-render.py -t ihp-sg13g2 -w 2048 -s 4 -b black -l tm2,tv2,TopMetal2.filler,passiv -o $(RENDER_IMG_DIR)/$(TOP)_black_TM2 $(LAY_DIR)/$(TOP)_logo_fill.gds.gz
.PHONY: render-gds

render-rtl: RENDER_RTL_FILES = $(filter $(SRC_DIR)/$(TOP).sv $(SRC_DIR)/$(CELL).sv,$(LINT_VERILOG_FILES))
render-rtl: ## Draw the RTL of CELL cell (chip_top or chip_core) as a schematic in render/img/<CELL>_rtl.svg using sak-net2svg.py (usage: make render-rtl [CELL=<cellname>])
	mkdir -p $(RENDER_IMG_DIR)/ $(XSCHEM_TB_DIR)/simulations
# sak-net2svg.py reads one HDL file, and `celldefine makes a source a box with its plain cell name
	printf '%s\n' $(patsubst %,'`include "%"',$(abspath $(RENDER_RTL_FILES))) $(patsubst %,'`celldefine' '`include "%"',$(abspath $(filter-out $(RENDER_RTL_FILES),$(LINT_VERILOG_FILES)) $(PAD_VERILOG))) > $(XSCHEM_TB_DIR)/simulations/$(CELL)_rtl.sv
# chip_core has parameters without defaults, so it is taken out of chip_top, where Yosys names it after its instance
	sak-net2svg.py $(XSCHEM_TB_DIR)/simulations/$(CELL)_rtl.sv $(RENDER_IMG_DIR)/$(CELL)_rtl.svg $(TOP) $(if $(filter-out $(TOP),$(CELL)),-- --top '$(CELL)$$$(TOP).i_$(CELL)')
.PHONY: render-rtl
# ================================================================================================


# Build Targets
build-bondpad: ## Build the bondpad in ip/sg13g2_ip__bondpad_70x70/
	@$(MAKE) -C $(IP_DIR)/sg13g2_ip__bondpad_70x70 all
.PHONY: build-bondpad

build-rfpad: ## Build the RF pad in ip/sg13g2_ip__rfpad_70x70/
	@$(MAKE) -C $(IP_DIR)/sg13g2_ip__rfpad_70x70 all
.PHONY: build-rfpad

build-logos: ## Build the logos in ip/sg13g2_ip__jku/, ip/sg13g2_ip__jku_names/ and ip/sg13g2_ip__template_name/
	@$(MAKE) -C $(IP_DIR)/sg13g2_ip__jku all
	@$(MAKE) -C $(IP_DIR)/sg13g2_ip__jku_names all
	@$(MAKE) -C $(IP_DIR)/sg13g2_ip__template_name all
.PHONY: build-logos

build-counter: ## Build the counter macro
	@$(MAKE) -C $(MACROS_DIR)/counter all
.PHONY: build-counter

build-inverter: ## Build the inverter macro
	@$(MAKE) -C $(MACROS_DIR)/inverter all
.PHONY: build-inverter

build-macros: ## Build all enabled macros (counter and inverter)
	$(MAKE) build-counter
	$(MAKE) build-inverter
.PHONY: build-macros

add-logo-fill: ## Redo the chip logo and fill structures on the last LibreLane run and copy the GDS with logo & filler to layout/ (usage: make add-logo-fill [FILLER=<klayout|magic|gdsfill>])
	$(LIBRELANE) -c CHIP_FINISH_FILLER=$(FILLER) --save-views-to $(FLOW_FINAL_DIR)/ --last-run --from ChipFinish.Logo --to ChipFinish.Fill
	rm -f $(LAY_DIR)/$(TOP)_logo_fill.gds.gz
	cp -r $(FLOW_FINAL_DIR)/gds/$(TOP)_logo_fill.gds $(LAY_DIR)/$(TOP)_logo_fill.gds
	gzip -n $(LAY_DIR)/$(TOP)_logo_fill.gds
.PHONY: add-logo-fill

build-top: ## Build the chip (LibreLane with logo & filler, copy reports/GDS/netlist/render, record the manifest, render final GDS, summarize the run)
	$(MAKE) librelane-nodrc
	$(MAKE) copy-reports
	$(MAKE) manifest
	$(MAKE) copy-gds
	$(MAKE) copy-netlist
	$(MAKE) copy-render
	$(MAKE) render-gds
	$(MAKE) run-summary
#	$(MAKE) librelane-openroad
.PHONY: build-top

build-all: ## Build the bondpad, RF pad, logos, macros and the chip top-level
	$(MAKE) init-submodules
	$(MAKE) build-bondpad
	$(MAKE) build-rfpad
	$(MAKE) build-logos
	$(MAKE) build-macros
	$(MAKE) build-top
.PHONY: build-all
# ================================================================================================


# DRC Targets
klayout-drc-minimum: ## Run minimum pre-check KLayout DRC of the TOP cell with logo and filler (usage: make klayout-drc-minimum [DRC_JOBS=<n>])
	mkdir -p $(DRC_RPT_DIR)
	sak-drc.sh -d -k -l precheck $(_DRC_JOBS_OPT) -w $(DRC_RPT_DIR) $(LAY_DIR)/$(TOP)_logo_fill.gds.gz
.PHONY: klayout-drc-minimum

klayout-drc-regular: ## Run regular KLayout DRC of the TOP cell with logo and filler (usage: make klayout-drc-regular [DRC_JOBS=<n>])
	mkdir -p $(DRC_RPT_DIR)
	sak-drc.sh -d -k -l regular $(_DRC_JOBS_OPT) -w $(DRC_RPT_DIR) $(LAY_DIR)/$(TOP)_logo_fill.gds.gz
.PHONY: klayout-drc-regular

klayout-drc: ## Run KLayout DRC of the CELL cell (usage: make klayout-drc [CELL=<cellname>] [DRC_LEVEL=<precheck|macro|regular>] [DRC_JOBS=<n>])
	mkdir -p $(DRC_RPT_DIR)
	sak-drc.sh -d -k -l $(DRC_LEVEL) $(_DRC_JOBS_OPT) -w $(DRC_RPT_DIR) $(LAY_DIR)/$(CELL).gds.gz
.PHONY: klayout-drc

magic-drc: ## Run Magic DRC of the CELL cell (usage: make magic-drc [CELL=<cellname>])
	mkdir -p $(DRC_RPT_DIR)
	sak-drc.sh -d -m -p -w $(DRC_RPT_DIR) $(LAY_DIR)/$(CELL).gds.gz
.PHONY: magic-drc

gdscheck-drc-minimum: ## Run minimum pre-check gdscheck DRC of the TOP cell with logo and filler (usage: make gdscheck-drc-minimum [DRC_JOBS=<n>])
	mkdir -p $(DRC_RPT_DIR)
	sak-drc.sh -d -g -l precheck $(_DRC_JOBS_OPT) -w $(DRC_RPT_DIR) $(LAY_DIR)/$(TOP)_logo_fill.gds.gz
.PHONY: gdscheck-drc-minimum

gdscheck-drc-regular: ## Run regular gdscheck DRC of the TOP cell with logo and filler (usage: make gdscheck-drc-regular [DRC_JOBS=<n>])
	mkdir -p $(DRC_RPT_DIR)
	sak-drc.sh -d -g -l regular $(_DRC_JOBS_OPT) -w $(DRC_RPT_DIR) $(LAY_DIR)/$(TOP)_logo_fill.gds.gz
.PHONY: gdscheck-drc-regular

gdscheck-drc: ## Run gdscheck DRC of the CELL cell (usage: make gdscheck-drc [CELL=<cellname>] [DRC_LEVEL=<precheck|macro|regular>] [GDSCHECK_SUITE=<suite>|GDSCHECK_DECKS=<decks>] [DRC_JOBS=<n>])
	mkdir -p $(DRC_RPT_DIR)
	sak-drc.sh -d -g -l $(DRC_LEVEL) $(_GDSCHECK_SUITE_OPT) $(_GDSCHECK_DECKS_OPT) $(_DRC_JOBS_OPT) -w $(DRC_RPT_DIR) $(LAY_DIR)/$(CELL).gds.gz
.PHONY: gdscheck-drc
# ================================================================================================


# LVS Targets
klayout-lvs-netlist: ## Build the CDL reference netlist of the top-level KLayout LVS (usage: make klayout-lvs-netlist [CELL=<cellname>])
	mkdir -p $(NET_SCH_DIR)
	python3 $(SCRIPTS_DIR)/lvs_top.py netlist --engine klayout --top $(TOP) --cell $(CELL)
.PHONY: klayout-lvs-netlist

klayout-lvs: ## Run the top-level KLayout LVS of the CELL cell (usage: make klayout-lvs [CELL=<cellname>])
	$(MAKE) klayout-lvs-netlist CELL=$(CELL)
	rm -rf $(LVS_RPT_DIR)/$(CELL).klayout.lvs
	mkdir -p $(LVS_RPT_DIR)
#	sak-lvs.sh judges the .lvsdb, with -J for the nets config.yaml joins (lvs_top.py sak-args), and lvs_top.py check records its exit code.
	sak-lvs.sh -d -k $$(python3 $(SCRIPTS_DIR)/lvs_top.py sak-args --engine klayout) -w $(LVS_RPT_DIR) -s $(NET_SCH_DIR)/$(CELL)_klayout.cdl -l $(LAY_DIR)/$(CELL).gds.gz -c $(CELL); \
	python3 $(SCRIPTS_DIR)/lvs_top.py check --engine klayout --cell $(CELL) --rc $$?
.PHONY: klayout-lvs

magic-lvs-netlist: ## Build the SPICE reference netlist of the top-level Magic + Netgen LVS (usage: make magic-lvs-netlist [CELL=<cellname>])
	mkdir -p $(NET_SCH_DIR)
	python3 $(SCRIPTS_DIR)/lvs_top.py netlist --engine magic --top $(TOP) --cell $(CELL)
.PHONY: magic-lvs-netlist

magic-lvs: ## Run the top-level Magic + Netgen LVS of the CELL cell (usage: make magic-lvs [CELL=<cellname>])
	$(MAKE) magic-lvs-netlist CELL=$(CELL)
	mkdir -p $(LVS_RPT_DIR)
#	sak-lvs.sh -H compares cell by cell, with the flattened cells, black boxes, diode models and Netgen setup of flow/lvs/ (lvs_top.py sak-args), and lvs_top.py check records its exit code.
	sak-lvs.sh -d -m $$(python3 $(SCRIPTS_DIR)/lvs_top.py sak-args --engine magic) -w $(LVS_RPT_DIR) -s $(NET_SCH_DIR)/$(CELL)_magic.spice -l $(LAY_DIR)/$(CELL).gds.gz -c $(CELL); \
	python3 $(SCRIPTS_DIR)/lvs_top.py check --engine magic --cell $(CELL) --rc $$?
.PHONY: magic-lvs
# ================================================================================================


# PEX Targets
symbol-pex: ## Build the Xschem PEX symbol <CELL>_pex.sym from <CELL>.sym (usage: make symbol-pex [CELL=<cellname>] [PEX_MERGED_PINS="<pin> ..."])
	@if [ ! -f $(XSCHEM_SCH_DIR)/$(CELL).sym ]; then \
		echo "No symbol $(XSCHEM_SCH_DIR)/$(CELL).sym found, skipping PEX symbol generation."; \
	else \
		sed 's/type=subcircuit/type=primitive/' $(XSCHEM_SCH_DIR)/$(CELL).sym > $(XSCHEM_SCH_DIR)/$(CELL)_pex.sym; \
		if ! grep -q 'type=primitive' $(XSCHEM_SCH_DIR)/$(CELL)_pex.sym; then \
			rm -f $(XSCHEM_SCH_DIR)/$(CELL)_pex.sym; \
			echo "ERROR: $(XSCHEM_SCH_DIR)/$(CELL).sym declares neither type=subcircuit nor type=primitive!"; \
			exit 1; \
		fi; \
		python3 $(SCRIPTS_DIR)/prune_pex_symbol.py $(XSCHEM_SCH_DIR)/$(CELL)_pex.sym --merged $(PEX_MERGED_PINS); \
		echo "Wrote $(XSCHEM_SCH_DIR)/$(CELL)_pex.sym (copy of $(CELL).sym with type=primitive)."; \
	fi
.PHONY: symbol-pex

check-ports: ## Compare the pins of <CELL>.sym with the ports of the layout SPICE netlist (usage: make check-ports [CELL=<cellname>])
	python3 $(SCRIPTS_DIR)/check_top_ports.py $(XSCHEM_SCH_DIR)/$(CELL).sym $(NET_SPICE_DIR)/$(CELL).spice
.PHONY: check-ports

klayout-pex: ## Run Parasitic Extraction with the KPEX 2.5D engine of the CELL cell (usage: make klayout-pex [CELL=<cellname>] [EXT_MODE=<1|2|3>] [KPEX_REDUCE=<none|floating|ticer>] [PEX_SUB_NET=<net>])
	mkdir -p $(NET_PEX_DIR)
	$(MAKE) symbol-pex CELL=$(CELL)
	$(MAKE) check-ports CELL=$(CELL)
#	kpex reads the schematic as SPICE, so it gets the CDL netlist, or a dummy schematic for a cell without one.
	@if [ -f $(XSCHEM_SCH_DIR)/$(CELL).sch ]; then $(MAKE) klayout-lvs-netlist CELL=$(CELL); fi
	sak-pex.sh -d -k -m $(EXT_MODE) -n $(CELL)_pex -R $(KPEX_REDUCE) -g "$(PEX_SUB_NET)" $(if $(wildcard $(XSCHEM_SCH_DIR)/$(CELL).sch),-S $(NET_SCH_DIR)/$(CELL)_klayout.cdl) -w $(NET_PEX_DIR) $(LAY_DIR)/$(CELL).gds.gz
	mv $(NET_PEX_DIR)/$(CELL).pex.spice $(NET_PEX_DIR)/$(CELL)_klayout_pex_$(EXT_MODE).spice
	@if [ -f $(XSCHEM_SCH_DIR)/$(CELL)_pex.sym ]; then \
		echo "Reordering pins in $(CELL)_klayout_pex_$(EXT_MODE).spice to match $(CELL)_pex.sym..."; \
		sak-pin-reorder.py $(XSCHEM_SCH_DIR)/$(CELL)_pex.sym $(NET_PEX_DIR)/$(CELL)_klayout_pex_$(EXT_MODE).spice --format spice; \
	else \
		echo "No symbol $(XSCHEM_SCH_DIR)/$(CELL)_pex.sym found, skipping pin reorder."; \
	fi
	python3 $(SCRIPTS_DIR)/check_pex_ports.py $(NET_PEX_DIR)/$(CELL)_klayout_pex_$(EXT_MODE).spice
.PHONY: klayout-pex

magic-pex: ## Run Parasitic Extraction with Magic of the CELL cell (usage: make magic-pex [CELL=<cellname>] [EXT_MODE=<1|2|3>] [CTHRESH=<fF>] [THRESHOLD=<mOhm>] [MINRES=<mOhm>] [MINDELAY=<ps>])
	mkdir -p $(NET_PEX_DIR)
	$(MAKE) symbol-pex CELL=$(CELL)
	$(MAKE) check-ports CELL=$(CELL)
	sak-pex.sh -d -m $(EXT_MODE) -n $(CELL)_pex -c $(CTHRESH) -t $(THRESHOLD) -r $(MINRES) -y $(MINDELAY) -w $(NET_PEX_DIR) $(LAY_DIR)/$(CELL).gds.gz
	mv $(NET_PEX_DIR)/$(CELL).pex.spice $(NET_PEX_DIR)/$(CELL)_magic_pex_$(EXT_MODE).spice
	rm -f $(NET_PEX_DIR)/pex_$(CELL).tcl
	@if [ -f $(XSCHEM_SCH_DIR)/$(CELL)_pex.sym ]; then \
		echo "Reordering pins in $(CELL)_magic_pex_$(EXT_MODE).spice to match $(CELL)_pex.sym..."; \
		sak-pin-reorder.py $(XSCHEM_SCH_DIR)/$(CELL)_pex.sym $(NET_PEX_DIR)/$(CELL)_magic_pex_$(EXT_MODE).spice --format spice; \
	else \
		echo "No symbol $(XSCHEM_SCH_DIR)/$(CELL)_pex.sym found, skipping pin reorder."; \
	fi
	python3 $(SCRIPTS_DIR)/check_pex_ports.py $(NET_PEX_DIR)/$(CELL)_magic_pex_$(EXT_MODE).spice
.PHONY: magic-pex
# ================================================================================================


# Verify Targets
klayout-verify: ## Verify CELL cell with KLayout (usage: make klayout-verify [CELL=<cellname>])
	$(MAKE) klayout-drc CELL=$(CELL)
	$(MAKE) klayout-lvs CELL=$(CELL)
	$(MAKE) klayout-pex CELL=$(CELL)
.PHONY: klayout-verify

magic-verify: ## Verify CELL cell with Magic, LVS and PEX (usage: make magic-verify [CELL=<cellname>])
# The flows leave the Magic DRC out until the foundry cells are clean in it, make magic-drc still runs it
#	$(MAKE) magic-drc CELL=$(CELL)
	$(MAKE) magic-lvs CELL=$(CELL)
	$(MAKE) magic-pex CELL=$(CELL)
.PHONY: magic-verify
# ================================================================================================


# Macro XOR Target
# The macros and IP blocks that flow/librelane/config.yaml merges into the chip GDS (MACROS and EXTRA_GDS), each as <cell>:<GDS it comes from>
MACRO_GDS := \
	counter_top:$(MACROS_DIR)/counter/final/gds/counter_top.gds \
	inverter_top:$(MACROS_DIR)/inverter/final/gds/inverter_top.gds \
	RM_IHPSG13_1P_1024x32_c2_bm_bist:$(PDK_ROOT)/$(PDK)/libs.ref/sg13g2_sram/gds/RM_IHPSG13_1P_1024x32_c2_bm_bist.gds \
	sg13g2_ip__jku:$(IP_DIR)/sg13g2_ip__jku/final/gds/sg13g2_ip__jku.gds \
	sg13g2_ip__jku_names:$(IP_DIR)/sg13g2_ip__jku_names/final/gds/sg13g2_ip__jku_names.gds \
	sg13g2_ip__template_name:$(IP_DIR)/sg13g2_ip__template_name/final/gds/sg13g2_ip__template_name.gds \
	sg13g2_ip__bondpad_70x70:$(IP_DIR)/sg13g2_ip__bondpad_70x70/final/gds/sg13g2_ip__bondpad_70x70.gds

check-macro-xor: ## XOR each macro and IP block in the TOP cell with logo and filler against the GDS it comes from, fails on a geometry difference
	mkdir -p $(XOR_RPT_DIR)
	@status=0; for m in $(MACRO_GDS); do \
		echo "check-macro-xor: $${m%%:*}"; \
		sak-gds-xor.py -c $${m%%:*} -o $(XOR_RPT_DIR)/$${m%%:*}.xor.gds $(LAY_DIR)/$(TOP)_logo_fill.gds.gz $${m#*:} || status=1; \
	done; exit $$status
.PHONY: check-macro-xor
# ================================================================================================


# Logic Equivalence Check Target
LEC_DIR := flow/eqy
# Unpowered netlist that lec proves against the RTL (default: the netlist of copy-netlist)
# Override with: make lec LEC_NETLIST=<netlist>
LEC_NETLIST ?= $(NET_NL_DIR)/$(TOP).nl.v
LEC_LIB     := $(PDK_ROOT)/$(PDK)/libs.ref/sg13g2_stdcell/lib/sg13g2_stdcell_typ_1p20V_25C.lib.gz
LEC_IO      := $(PDK_ROOT)/$(PDK)/libs.ref/sg13g2_io/verilog/sg13g2_io.v
LEC_SRAM    := $(PDK_ROOT)/$(PDK)/libs.ref/sg13g2_sram/lib/RM_IHPSG13_1P_1024x32_c2_bm_bist_typ_1p20V_25C.lib.gz

lec: ## Prove the chip netlist equivalent to the RTL with EQY, the macros, the SRAM and the IO cells as black boxes (usage: make lec [LEC_NETLIST=<netlist>])
	@if [ ! -f $(LEC_NETLIST) ]; then \
		echo "No netlist $(LEC_NETLIST) found. Run 'make build-top' (or 'make copy-netlist') first."; \
		exit 1; \
	fi
	rm -rf $(LEC_DIR)/work
	ln -sf $(abspath $(LEC_NETLIST)) $(LEC_DIR)/gate.nl.v
	ln -sf $(LEC_LIB) $(LEC_DIR)/stdcell.lib.gz
	ln -sf $(LEC_IO) $(LEC_DIR)/io.v
	ln -sf $(LEC_SRAM) $(LEC_DIR)/sram.lib.gz
	cd $(LEC_DIR) && eqy -f -d work $(TOP).eqy
.PHONY: lec
# ================================================================================================


# Via Redundancy and Current Density Targets
check-via-redundancy: ## Report the single cuts whose failure opens a net in the wiring of the TOP cell with logo and filler, a report that never fails
	mkdir -p $(VIA_RPT_DIR)
	sak-via-redundancy.py -w $(VIA_RPT_DIR) -b '*' -k 'VIA_*' -k '$(TOP)' $(LAY_DIR)/$(TOP)_logo_fill.gds.gz
.PHONY: check-via-redundancy

check-current-density: ## Check the DC current of every wire and cut of the TOP cell with logo and filler against the PDK limits, from the current budget flow/current_density/<TOP>.yaml
	mkdir -p $(CURRENT_RPT_DIR)
	sak-current-density.py check -w $(CURRENT_RPT_DIR) -b $(CURRENT_DIR)/$(TOP).yaml $(LAY_DIR)/$(TOP)_logo_fill.gds.gz
.PHONY: check-current-density
# ================================================================================================


# Packaging Target
bondplan: ## Generate the bondplan (die in package + bondwires + pin table) in packaging/ (usage: make bondplan [VERSION=<version>])
	cd $(PACKAGING_DIR) && python3 scripts/run_bondplan.py config.yaml DESIGN_NAME=$(TOP) VERSION=$(VERSION)
.PHONY: bondplan
# ================================================================================================


# Build, Verify, Simulate and Package All Target
all: ## Build, lint, verify, simulate and package the whole chip
	$(MAKE) build-all
	$(MAKE) lint-verilog
	$(MAKE) lec
	$(MAKE) check-macro-xor
# Magic stops on the foundry cells of the chip, so its DRC stays out until they are clean
#	$(MAKE) magic-drc CELL=$(TOP)
#	$(MAKE) magic-drc CELL=$(TOP)_logo_fill
# Not regular: it also runs the advisory recommended rules, which the chip fails where IHP's bondpad PCell meets its IO cells
	$(MAKE) klayout-drc-minimum
	$(MAKE) gdscheck-drc-regular
	$(MAKE) check-via-redundancy
	$(MAKE) check-current-density
	$(MAKE) klayout-lvs CELL=$(TOP)_logo_fill
	$(MAKE) magic-lvs CELL=$(TOP)_logo_fill
	$(MAKE) sim-all
	$(MAKE) bondplan
.PHONY: all
# ================================================================================================


# Release Target
release: ## Copy the gds, netlist files and chip renders to the release folder and write the MD5 checksum of the gds (usage: make release VERSION=<version>)
	mkdir -p $(RELEASE_DIR)/v.$(VERSION)/gds
	mkdir -p $(RELEASE_DIR)/v.$(VERSION)/netlist
	mkdir -p $(RELEASE_DIR)/v.$(VERSION)/img
	cp -f $(LAY_DIR)/$(TOP)_logo_fill.gds.gz $(RELEASE_DIR)/v.$(VERSION)/gds/$(TOP)_logo_fill.gds.gz
	cd $(RELEASE_DIR)/v.$(VERSION)/gds && md5sum $(TOP)_logo_fill.gds.gz > $(TOP)_logo_fill.gds.gz.md5
	cp -r $(NET_SCH_DIR)/. $(RELEASE_DIR)/v.$(VERSION)/netlist/schematic
	cp -r $(NET_PNL_DIR)/. $(RELEASE_DIR)/v.$(VERSION)/netlist/pnl
	cp -r $(NET_SPICE_DIR)/. $(RELEASE_DIR)/v.$(VERSION)/netlist/spice
	cp -f $(RENDER_IMG_DIR)/$(TOP)_black.png $(RELEASE_DIR)/v.$(VERSION)/img/$(TOP)_black.png
	cp -f $(RENDER_IMG_DIR)/$(TOP)_white.png $(RELEASE_DIR)/v.$(VERSION)/img/$(TOP)_white.png
	cp -f $(RENDER_IMG_DIR)/$(TOP)_black_TM2.png $(RELEASE_DIR)/v.$(VERSION)/img/$(TOP)_black_TM2.png
	cp -f $(RENDER_IMG_DIR)/$(TOP)_librelane.png $(RELEASE_DIR)/v.$(VERSION)/img/$(TOP)_librelane.png
	cp -f $(PACKAGING_RENDER_DIR)/*_bondplan_black.png $(RELEASE_DIR)/v.$(VERSION)/img/
	cp -f $(PACKAGING_RENDER_DIR)/*_bondplan_white.png $(RELEASE_DIR)/v.$(VERSION)/img/
.PHONY: release
# ================================================================================================


# Regression Target
regression: ## Regression test target for IIC-OSIC-TOOLS
# 	Analog macro: inverter (Xschem + CACE + layout scripts + DRC/LVS/PEX + build-top)
	$(MAKE) -C $(MACROS_DIR)/inverter sim-xschem TB=inverter_tb_dc_vout
# 	ONE CACE run: the lightweight AC VDD sweep (no Monte-Carlo) to keep runtime short.
	cd $(MACROS_DIR)/inverter/verification/cace && cace inverter.yaml -p ac_params && rm -rf _runs _docs netlist
# 	The layouts from their KLayout scripts, so the checks below run on what the scripts write with the installed PDK.
	$(MAKE) -C $(MACROS_DIR)/inverter klayout-script-all
# 	KLayout DRC, LVS and PEX and Magic LVS and PEX of the inverter_top cell.
	$(MAKE) -C $(MACROS_DIR)/inverter klayout-verify CELL=inverter_top
	$(MAKE) -C $(MACROS_DIR)/inverter magic-verify CELL=inverter_top
# 	The PEX port check, all three copies: nodes between devices in series pass, lost connections fail.
	bash $(SCRIPTS_DIR)/tests/test_check_pex_ports.sh $(SCRIPTS_DIR)/check_pex_ports.py $(MACROS_DIR)/counter/scripts/check_pex_ports.py $(MACROS_DIR)/inverter/scripts/check_pex_ports.py
	$(MAKE) -C $(MACROS_DIR)/inverter build-top
	$(MAKE) -C $(MACROS_DIR)/inverter render-netlist CELL=inverter
# 	Via redundancy, and the current view and current density of the layout the scripts just wrote.
	$(MAKE) -C $(MACROS_DIR)/inverter check-via-redundancy
	$(MAKE) -C $(MACROS_DIR)/inverter current-view
	$(MAKE) -C $(MACROS_DIR)/inverter check-current-density

# 	Digital macro: counter (Verilator, Icarus, cocotb, ngspice d_cosim, yosys/FPGA, LibreLane, xspice)
	$(MAKE) -C $(MACROS_DIR)/counter lint-verilog-all
	$(MAKE) -C $(MACROS_DIR)/counter sim-rtl-verilog
	$(MAKE) -C $(MACROS_DIR)/counter sim-rtl-cocotb
	$(MAKE) -C $(MACROS_DIR)/counter sim-rtl-xschem
	$(MAKE) -C $(MACROS_DIR)/counter sim-rtl-xschem SIM=verilator
	$(MAKE) -C $(MACROS_DIR)/counter build-fpga
# 	The schematics of the RTL and of both FPGA netlists, so that a broken sak-net2svg.py fails the regression.
	$(MAKE) -C $(MACROS_DIR)/counter render-rtl
	$(MAKE) -C $(MACROS_DIR)/counter/fpga visualize visualize_generic
# 	librelane-magicdrc: full RTL-to-GDS. KLayout DRC skipped for runtime, so copy-reports copies the Magic DRC report only.
	$(MAKE) -C $(MACROS_DIR)/counter librelane-magicdrc
	$(MAKE) -C $(MACROS_DIR)/counter copy-reports
	$(MAKE) -C $(MACROS_DIR)/counter copy-final
	$(MAKE) -C $(MACROS_DIR)/counter copy-netlist
# 	Gate-level flows that depend on the LibreLane outputs above.
	$(MAKE) -C $(MACROS_DIR)/counter render-netlist
	$(MAKE) -C $(MACROS_DIR)/counter lec
	$(MAKE) -C $(MACROS_DIR)/counter lec-mutant
	$(MAKE) -C $(MACROS_DIR)/counter sim-gl-cocotb
	$(MAKE) -C $(MACROS_DIR)/counter sim-gl-sdf-cocotb-overclock
	$(MAKE) -C $(MACROS_DIR)/counter sim-gl-sdf-cocotb
	$(MAKE) -C $(MACROS_DIR)/counter sim-gl-power-cocotb
# 	The power of the timed wrapper counter_top_sdf, from its own waveform through COCOTB_WAVE_TOP and POWER_SCOPE.
	$(MAKE) -C $(MACROS_DIR)/counter sim-gl-power-cocotb SDF=1 COCOTB_WAVE_TOP=counter_top_sdf POWER_SCOPE=counter_top_sdf/u_counter_top POWER_RPT=testbenches/cocotb/sim_build/sim_gl_power_cocotb_sdf.rpt
	grep -q counter_top_sdf.vcd $(MACROS_DIR)/counter/testbenches/cocotb/sim_build/sim_gl_power_cocotb_sdf.rpt
# 	Via redundancy, and the current view and current density of the final GDS, whose view the chip check below reads.
	$(MAKE) -C $(MACROS_DIR)/counter check-via-redundancy
	$(MAKE) -C $(MACROS_DIR)/counter current-view
	$(MAKE) -C $(MACROS_DIR)/counter check-current-density
	$(MAKE) -C $(MACROS_DIR)/counter generate-xspice
	$(MAKE) -C $(MACROS_DIR)/counter sim-gl-xschem

# 	Top-level assembly
	$(MAKE) init-submodules
	$(MAKE) build-bondpad
# 	Magic DRC of a cell it passes, so that a broken Magic fails the regression.
	$(MAKE) -C $(IP_DIR)/sg13g2_ip__bondpad_70x70 magic-drc
	$(MAKE) build-rfpad
	$(MAKE) -C $(IP_DIR)/sg13g2_ip__jku all
	$(MAKE) lint-verilog
	$(MAKE) render-rtl
	$(MAKE) render-rtl CELL=chip_core
# 	librelane-nodrc: full RTL-to-GDS. DRC is skipped for runtime.
	$(MAKE) librelane-nodrc
# 	gdscheck and KLayout DRC of the chip GDS this run built, so that a PDK or tool update that breaks the routing, the fill or a rule deck fails the regression.
	$(MAKE) copy-gds
	$(MAKE) check-macro-xor
	$(MAKE) gdscheck-drc-regular
	$(MAKE) klayout-drc-minimum
# 	Via redundancy and current density of the same chip GDS, the latter from the current views the macros wrote above.
# 	The current density check refuses the chip when its copy of the counter or the inverter differs from the macro built above.
	$(MAKE) check-via-redundancy
	$(MAKE) check-current-density
# 	Top-level LVS of the chip this run built, against the netlists of the same run, as in make all.
	$(MAKE) copy-netlist
	$(MAKE) lec
	$(MAKE) klayout-lvs CELL=$(TOP)_logo_fill
	$(MAKE) magic-lvs CELL=$(TOP)_logo_fill
# 	ONE Chipify case of the inverter: the nominal corner through all three testbenches, fails on a simulation error.
# 	Last, since Chipify 0.2.3 deletes /dev/null when it runs as root, as in CI, and LibreLane's Netgen LVS reads /dev/null (iic-jku/chipify#4).
	cd $(MACROS_DIR)/inverter/verification/chipify && chipify-cli -c inverter_corners.yaml --case 0
.PHONY: regression
# ================================================================================================


# Clean Targets
clean: ## Delete all generated chip top-level files and folders (LibreLane runs, layout, netlists, render, reports, simulation and packaging outputs)
	rm -rf $(LIBRELANE_DIR)/runs $(FLOW_FINAL_DIR)
	rm -rf $(LEC_DIR)/work $(LEC_DIR)/gate.nl.v $(LEC_DIR)/stdcell.lib.gz $(LEC_DIR)/io.v $(LEC_DIR)/sram.lib.gz
	rm -rf $(LAY_DIR)
	rm -rf $(NET_SCH_DIR) $(NET_LAY_DIR) $(NET_PEX_DIR) $(NET_PNL_DIR) $(NET_NL_DIR) $(NET_SPICE_DIR) $(NET_SPEF_DIR) $(NET_SDC_DIR)
	rm -rf $(RENDER_IMG_DIR)
	rm -rf $(DRC_RPT_DIR) $(LVS_RPT_DIR) $(VIA_RPT_DIR) $(CURRENT_RPT_DIR) $(XOR_RPT_DIR) $(REPORT_DIR)
	rm -rf $(XSCHEM_SCH_DIR)/simulations $(XSCHEM_TB_DIR)/simulations
	rm -rf $(SIM_PLOT_DIR)/data $(SIM_PLOT_DIR)/figures $(SIM_PLOT_DIR)/__pycache__
	rm -rf $(COCOTB_DIR)/sim_build
	rm -rf $(SCRIPTS_DIR)/__pycache__ $(COCOTB_DIR)/__pycache__ $(PACKAGING_DIR)/scripts/__pycache__ $(LIBRELANE_DIR)/plugins/__pycache__
	rm -rf $(PACKAGING_RENDER_DIR)
	rm -f $(PACKAGING_DIR)/result.md
	rm -f $(PACKAGING_DIR)/layout/$(TOP)_bondplan.gds $(PACKAGING_DIR)/layout/$(TOP)_logo_TM2.gds.gz
	rm -f $(PACKAGING_DIR)/layout/$(PACKAGE_NAME).gds
.PHONY: clean

clean-all: ## Delete all generated files of the chip top-level, the IPs and the macros
	$(MAKE) clean
	$(MAKE) -C $(IP_DIR)/sg13g2_ip__bondpad_70x70 clean
	$(MAKE) -C $(IP_DIR)/sg13g2_ip__rfpad_70x70 clean
	$(MAKE) -C $(IP_DIR)/sg13g2_ip__jku clean
	$(MAKE) -C $(IP_DIR)/sg13g2_ip__jku_names clean
	$(MAKE) -C $(IP_DIR)/sg13g2_ip__template_name clean
	$(MAKE) -C $(MACROS_DIR)/counter clean
	$(MAKE) -C $(MACROS_DIR)/inverter clean
.PHONY: clean-all
# ================================================================================================
# template-only


# Project Target
project: ## Start a new chip from this template, the target deletes itself (usage: make project NAME=<name> [DRY_RUN=1] [FORCE=1])
	@python3 $(SCRIPTS_DIR)/new_project.py --name '$(NAME)' --name-origin '$(origin NAME)' $(if $(filter 1,$(DRY_RUN)),--dry-run) $(if $(filter 1,$(FORCE)),--force)
.PHONY: project
# ================================================================================================
# /template-only
