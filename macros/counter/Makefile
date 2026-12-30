# SPDX-FileCopyrightText: 2026 Simon Dorrer and Harald Pretl
# SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1

MAKEFILE_DIR := $(shell dirname $(realpath $(firstword $(MAKEFILE_LIST))))

# Newest run of the librelane targets: their RUN_<date>_<time> tags sort by time, a run with its own --run-tag is left out
# Override with: make copy-reports RUN_TAG=<run>
RUN_TAG ?= $(notdir $(lastword $(sort $(wildcard $(LIBRELANE_DIR)/runs/RUN_*))))

# Variables
TOP = counter_top

.DEFAULT_GOAL := help

# PDK Guard
# Override with: make <target> REQUIRED_PDK=<pdk>, an empty value skips the check
REQUIRED_PDK ?= ihp-sg13g2

# Goals that do not read the PDK
PDK_FREE_GOALS = help clean run-summary render-rtl

ifneq ($(REQUIRED_PDK),)
ifneq ($(filter-out $(PDK_FREE_GOALS),$(or $(MAKECMDGOALS),$(.DEFAULT_GOAL))),)
ifneq ($(PDK),$(REQUIRED_PDK))
$(error PDK is "$(PDK)", but this macro needs "$(REQUIRED_PDK)". Run `sak-pdk $(REQUIRED_PDK)` in this shell and retry, or pass REQUIRED_PDK= to skip this check)
endif
endif
endif
# ================================================================================================


# Cell name for verification targets (default: top-level cell)
# Override with: make <target> CELL=<cellname>
CELL ?= $(TOP)

# PEX mode (1 = C-decoupled, 2 = C-coupled, 3 = full-RC)
# Override with: make <target> EXT_MODE=<1|2|3>
EXT_MODE ?= 3

# Port net that klayout-pex ties the substrate port sub! of the kpex 2.5D netlist to (sak-pex.sh -g), as Magic ties the substrate to VSS. Empty keeps sub! as a port, which <CELL>_pex.sym does not have.
# Override with: make klayout-pex PEX_SUB_NET=<net>
PEX_SUB_NET ?= VSS

# Reduction of the full-RC netlist of klayout-pex (sak-pex.sh -R, only used in EXT_MODE=3; default: ticer): none, floating (merges the floating islands and removes the capacitor-only nodes) or ticer (floating plus TICER node elimination). TICER leaves fewer elements and a faster simulation, and ngspice with KLU can lose the operating point of an unreduced RC netlist (resistors below 1 mOhm).
# Override with: make klayout-pex KPEX_REDUCE=<none|floating|ticer>
KPEX_REDUCE ?= ticer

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

# Set the waveform viewer GTKWave or Surfer (default: gtkwave)
# Override with: make <target> WAVEFORM_VIEWER=<gtkwave|surfer>
WAVEFORM_VIEWER ?= gtkwave

# Extra options for the sak-open.py file browser (e.g. --all to include build outputs)
# Override with: make open OPEN_ARGS=<options>
OPEN_ARGS ?=

# Gate-level netlist that lec proves equivalent to the RTL (default: the committed final netlist)
# Override with: make lec LEC_NETLIST=<netlist>
LEC_NETLIST ?= final/nl/$(TOP).nl.v

# FORCE=1 lets symbol-gl and symbol-rtl overwrite an existing symbol
# Override with: make symbol-gl FORCE=1
FORCE ?=

# Folder structure
COCOTB_DIR      := testbenches/cocotb
VERILOG_TB_DIR 	:= testbenches/verilog
XSCHEM_TB_DIR  	:= testbenches/xschem
XSCHEM_SCH_DIR  := schematic/xschem
SCRIPTS_DIR   	:= scripts
SIM_PLOT_DIR  	:= testbenches/xschem/plot_simulations
RENDER_IMG_DIR 	:= render/img
REPORT_DIR     	:= verification
SRC_DIR 		:= rtl
NET_NL_DIR    	:= netlist/nl
NET_PNL_DIR  	:= netlist/pnl
NET_SPICE_DIR 	:= netlist/spice
XSPICE_DIR  	:= netlist/xspice
NET_PEX_DIR   	:= netlist/pex
LIBRELANE_DIR 	:= flow/librelane
FLOW_FINAL_DIR 	:= flow/final
FINAL_DIR      	:= final
LAY_DIR        	:= final/gds
CURRENT_DIR    	:= final/current
VIA_RPT_DIR    	:= verification/via_redundancy
CURRENT_RPT_DIR	:= verification/current_density

# Variables for simulation and linting targets
# constants.sv defines the `COUNTER_MAX_DEFAULT / `CLK_FREQ_DEFAULT macros and must
# compile before any module that references them, so it is the first entry in MODULES_SIM
# and in both branches of _SIM_SRCS / _LINT_SRCS below (Yosys 0.64 cannot parse
# `import pkg::*` in a module header, see rtl/constants.sv).
MODULES_SYNTH := \
	$(SRC_DIR)/counter.sv \
	$(SRC_DIR)/counter_top.sv

MODULES_SIM :=  \
	$(SRC_DIR)/constants.sv \
	$(MODULES_SYNTH)

# Source files for sim-rtl-verilog: auto-selects MODULES_SIM when CELL == TOP, constants.sv + single-file otherwise (auto-detecting .sv/.v)
_SIM_SRCS = $(if $(filter $(CELL),$(TOP)),$(MODULES_SIM),$(SRC_DIR)/constants.sv $(or $(wildcard $(SRC_DIR)/$(CELL).sv),$(SRC_DIR)/$(CELL).v))

# Library that vlnggen writes for build-rtl-xschem: named after the first .v source, or .so without one
_VLNGGEN_SO = $(basename $(notdir $(firstword $(filter %.v,$(_SIM_SRCS))))).so

# RTL compiled by Icarus Verilog: ngspice simulates it, and symbol-rtl and symbol-check-rtl read the ports from it
_RTL_VVP = $(XSCHEM_TB_DIR)/simulations/$(CELL).vvp

# Source files for lint-verilog: constants + all synthesis sources for TOP, constants.sv + single-file (auto-detecting .sv/.v) otherwise
_LINT_SRCS = $(if $(filter $(CELL),$(TOP)),$(SRC_DIR)/constants.sv $(MODULES_SYNTH),$(SRC_DIR)/constants.sv $(or $(wildcard $(SRC_DIR)/$(CELL).sv),$(SRC_DIR)/$(CELL).v))

# Testbench extension: prefers <CELL>_tb.sv, falls back to <CELL>_tb.v (dot is added at use site)
_TB_EXT = $(if $(wildcard $(VERILOG_TB_DIR)/$(CELL)_tb.sv),sv,v)

# Waveform of a cocotb run: Icarus Verilog writes sim_build/<CELL>.fst, Verilator sim_build/dump.fst
_COCOTB_FST = $(COCOTB_DIR)/sim_build/$(if $(filter verilator,$(SIM)),dump,$(if $(filter $(TOP),$(CELL)),$(COCOTB_WAVE_TOP),$(CELL))).fst


# Help Target
help: ## Show this help message
	@echo 'Usage: make <target> [CELL=<cellname>] [EXT_MODE=<1|2|3>] [KPEX_REDUCE=<none|floating|ticer>] [PEX_SUB_NET=<net>] [CTHRESH=<fF>] [THRESHOLD=<mOhm>] [MINRES=<mOhm>] [MINDELAY=<ps>] [WAVEFORM_VIEWER=<gtkwave|surfer>] [SIM=<icarus|verilator>] [SDF_CORNER=<corner>] [SDF_TRIPLE=<min|typ|max>] [OVERCLOCK_PERIOD_NS=<ns>] [TB=<testbenchname>] [TB_RTL=<testbenchname>] [SCRIPT=<scriptname>] [OPEN_ARGS=<options>] [FORCE=1]'
	@echo ''
	@echo 'Available targets:'
	@grep -E '^[a-zA-Z0-9_.-]+:.*## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*## "}; {printf "  %-20s %s\n", $$1, $$2}'
	@echo ''
	@echo 'CELL defaults to $(TOP). Override to lint or simulate subcells.'
	@echo 'EXT_MODE defaults to 3 (full-RC). 1=C-decoupled, 2=C-coupled.'
	@echo 'CTHRESH is the capacitance threshold of magic-pex in fF in every EXT_MODE, smaller capacitors are left out of the netlist (default 0.01 = 10 aF).'
	@echo 'THRESHOLD/MINRES/MINDELAY are full-RC (EXT_MODE=3) extresist settings for magic-pex (defaults 10000 mOhm / 1000 mOhm / 1 ps).'
	@echo 'PEX_SUB_NET defaults to VSS. The port net that klayout-pex ties the substrate port sub! of the kpex 2.5D netlist to (empty keeps sub! as a port).'
	@echo 'KPEX_REDUCE defaults to ticer. Sets the RC network reduction of klayout-pex in EXT_MODE=3 (none|floating|ticer).'
	@echo 'WAVEFORM_VIEWER defaults to gtkwave. Use surfer to launch Surfer instead.'
	@echo 'SIM selects the simulator of sim-rtl-cocotb and sim-rtl-xschem, icarus (default) or verilator, and the waveform that sim-view-cocotb opens. The gate-level runs need icarus.'
	@echo 'SDF_CORNER selects the LibreLane corner of the SDF file for sim-gl-sdf-cocotb (default: $(SDF_CORNER)).'
	@echo 'SDF_TRIPLE selects the min, typ or max value of each SDF delay for sim-gl-sdf-cocotb (default: typ).'
	@echo 'OVERCLOCK_PERIOD_NS sets the clock period of sim-gl-sdf-cocotb-overclock in ns (default: $(OVERCLOCK_PERIOD_NS)).'
	@echo 'TB selects the Xschem testbench for sim-gl-xschem (default: <CELL>_tb_tran).'
	@echo 'TB_RTL selects the Xschem testbench for sim-rtl-xschem (default: <CELL>_tb_tran_rtl).'
	@echo 'SCRIPT selects the plotting script for sim-view-xschem (default: plot_<CELL>).'
	@echo 'OPEN_ARGS passes extra options to sak-open.py for the open target (e.g. --all).'
	@echo 'FORCE=1 lets symbol-gl and symbol-rtl overwrite an existing symbol instead of refusing.'
	@echo 'LEC_NETLIST selects the netlist for lec (default: final/nl/$(TOP).nl.v).'
	@echo 'REQUIRED_PDK defaults to $(REQUIRED_PDK). Every target except help, clean, run-summary and render-rtl aborts if $$PDK differs.'
.PHONY: help
# ================================================================================================


# Open Target
open: ## Open the design files of this folder in the sak-open.py file browser (needs the VNC/X11 desktop)
	sak-open.py $(OPEN_ARGS) .
.PHONY: open
# ================================================================================================


# Linter Targets
lint-verilog: ## Lint Verilog source files with Verilator (usage: make lint-verilog [CELL=<cellname>])
	verilator --lint-only -I"$(SRC_DIR)" $(_LINT_SRCS)
.PHONY: lint-verilog

lint-verilog-all: ## Lint all Verilog source files (counter, counter_top)
	$(MAKE) lint-verilog CELL=counter
	$(MAKE) lint-verilog
.PHONY: lint-verilog-all
# ================================================================================================


# Simulation Targets
# Testbench for the Xschem simulation targets (default: <CELL>_tb_tran)
# Override with: make <target> TB=<testbenchname>
TB ?= $(CELL)_tb_tran
# Testbench for sim-rtl-xschem (default: <CELL>_tb_tran_rtl)
# Override with: make sim-rtl-xschem TB_RTL=<testbenchname>
TB_RTL ?= $(CELL)_tb_tran_rtl
# Plotting script for sim-view-xschem (default: plot_<CELL>)
# Override with: make <target> SCRIPT=<scriptname>
SCRIPT ?= plot_$(CELL)
# LibreLane corner of the SDF file for sim-gl-sdf-cocotb (default: DEFAULT_CORNER of flow/librelane/config.yaml)
# Override with: make sim-gl-sdf-cocotb SDF_CORNER=<corner>
SDF_CORNER ?= nom_typ_1p50V_25C
# Value of each min:typ:max delay in the SDF file for sim-gl-sdf-cocotb (iverilog -T)
# Override with: make sim-gl-sdf-cocotb SDF_TRIPLE=<min|typ|max>
SDF_TRIPLE ?= typ
# Clock period of sim-gl-sdf-cocotb-overclock in ns, far below the delays of the netlist (default: 0.5)
# Override with: make sim-gl-sdf-cocotb-overclock OVERCLOCK_PERIOD_NS=<ns>
OVERCLOCK_PERIOD_NS ?= 0.5
# Simulator of sim-rtl-cocotb and sim-rtl-xschem, also selects the waveform of sim-view-cocotb (default: icarus)
# Override with: make <target> SIM=<icarus|verilator>
SIM ?= icarus

sim-rtl-verilog: ## Run RTL simulation of CELL cell with Icarus Verilog (usage: make sim-rtl-verilog [CELL=<cellname>])
	iverilog -g2012 -DSIM -o $(VERILOG_TB_DIR)/test_$(CELL) $(_SIM_SRCS) $(VERILOG_TB_DIR)/$(CELL)_tb.$(_TB_EXT)
	cd $(VERILOG_TB_DIR) && vvp test_$(CELL)
	rm -f $(VERILOG_TB_DIR)/test_$(CELL)
.PHONY: sim-rtl-verilog

sim-view-verilog: ## View CELL cell Verilog simulation waveforms (usage: make sim-view-verilog [CELL=<cellname>] [WAVEFORM_VIEWER=<gtkwave|surfer>])
	@if [ "$(WAVEFORM_VIEWER)" = "gtkwave" ]; then \
		$(WAVEFORM_VIEWER) $(VERILOG_TB_DIR)/$(CELL)_tb.vcd $(VERILOG_TB_DIR)/$(CELL)_tb.gtkw; \
	elif [ "$(WAVEFORM_VIEWER)" = "surfer" ]; then \
		$(WAVEFORM_VIEWER) -s $(VERILOG_TB_DIR)/$(CELL)_tb.surf.ron $(VERILOG_TB_DIR)/$(CELL)_tb.vcd; \
	else \
		$(WAVEFORM_VIEWER) $(VERILOG_TB_DIR)/$(CELL)_tb.vcd; \
	fi
.PHONY: sim-view-verilog

sim-rtl-cocotb: ## Run RTL simulation of CELL cell with cocotb (usage: make sim-rtl-cocotb [CELL=<cellname>] [SIM=<icarus|verilator>])
	cd $(COCOTB_DIR) && SIM=$(SIM) python3 $(CELL)_tb.py
.PHONY: sim-rtl-cocotb

sim-gl-cocotb: ## Run gate-level simulation of CELL cell with cocotb (usage: make sim-gl-cocotb [CELL=<cellname>])
	cd $(COCOTB_DIR) && GL=1 python3 $(CELL)_tb.py
.PHONY: sim-gl-cocotb

sim-gl-sdf-cocotb: ## Run timed gate-level simulation of CELL cell with cocotb and the SDF delays of one corner (usage: make sim-gl-sdf-cocotb [CELL=<cellname>] [SDF_CORNER=<corner>] [SDF_TRIPLE=<min|typ|max>])
	cd $(COCOTB_DIR) && GL=1 SDF=1 SDF_CORNER=$(SDF_CORNER) SDF_TRIPLE=$(SDF_TRIPLE) python3 $(CELL)_tb.py
.PHONY: sim-gl-sdf-cocotb

sim-gl-sdf-cocotb-overclock: ## Check that the timed gate-level simulation applies the SDF delays: at OVERCLOCK_PERIOD_NS it has to fail where the netlist without delays passes (usage: make sim-gl-sdf-cocotb-overclock [CELL=<cellname>] [SDF_CORNER=<corner>] [SDF_TRIPLE=<min|typ|max>] [OVERCLOCK_PERIOD_NS=<ns>])
	cd $(COCOTB_DIR) && GL=1 CLK_PERIOD_NS=$(OVERCLOCK_PERIOD_NS) python3 $(CELL)_tb.py
	rm -f $(COCOTB_DIR)/sim_build/results.xml
	@if (cd $(COCOTB_DIR) && GL=1 SDF=1 SDF_CORNER=$(SDF_CORNER) SDF_TRIPLE=$(SDF_TRIPLE) CLK_PERIOD_NS=$(OVERCLOCK_PERIOD_NS) python3 $(CELL)_tb.py); then \
		echo "sim-gl-sdf-cocotb-overclock: FAIL, the timed simulation passed at $(OVERCLOCK_PERIOD_NS) ns, so the SDF delays did not reach it"; \
		exit 1; \
	elif grep -q '<failure' $(COCOTB_DIR)/sim_build/results.xml 2>/dev/null; then \
		echo "sim-gl-sdf-cocotb-overclock: PASS, the timed simulation failed at $(OVERCLOCK_PERIOD_NS) ns"; \
	else \
		echo "sim-gl-sdf-cocotb-overclock: FAIL, the timed simulation stopped before a test failed"; \
		exit 1; \
	fi
.PHONY: sim-gl-sdf-cocotb-overclock

# Inputs of sim-gl-power-cocotb: the final views at DEFAULT_CORNER of flow/librelane/config.yaml (nom_typ_1p50V_25C)
POWER_LIBS        := $(PDK_ROOT)/$(PDK)/libs.ref/sg13g2_stdcell/lib/sg13g2_stdcell_typ_1p50V_25C.lib.gz
POWER_NETLISTS    := $(FINAL_DIR)/nl/$(TOP).nl.v
POWER_MACRO_SPEFS :=
POWER_SPEF        := $(FINAL_DIR)/spef/nom/$(TOP).nom.spef
POWER_SDC         := $(FINAL_DIR)/sdc/$(TOP).sdc
POWER_RPT         := $(REPORT_DIR)/sim_gl_power_cocotb.rpt
# A bench that simulates a wrapper around TOP names the wrapper in COCOTB_WAVE_TOP, which names the waveform file, and the path of TOP in it in POWER_SCOPE
# Override with: make <target> COCOTB_WAVE_TOP=<wrapper> POWER_SCOPE=<wrapper>/<instance of TOP>
COCOTB_WAVE_TOP   := $(TOP)
POWER_SCOPE       := $(TOP)

sim-gl-power-cocotb: ## Estimate the power of the final netlist with OpenSTA from the switching activity of the gate-level cocotb simulation
	@if [ ! -f $(POWER_SDC) ]; then \
		echo "No SDC $(POWER_SDC) found. Run 'make build-top' (or 'make copy-final') first."; \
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

sim-view-cocotb: ## View CELL cell cocotb simulation waveforms (usage: make sim-view-cocotb [CELL=<cellname>] [WAVEFORM_VIEWER=<gtkwave|surfer>] [SIM=<icarus|verilator>])
	@if [ "$(WAVEFORM_VIEWER)" = "gtkwave" ]; then \
		$(WAVEFORM_VIEWER) $(_COCOTB_FST) $(COCOTB_DIR)/$(CELL)_tb.gtkw; \
	elif [ "$(WAVEFORM_VIEWER)" = "surfer" ]; then \
		$(WAVEFORM_VIEWER) -s $(COCOTB_DIR)/$(CELL)_tb.surf.ron $(_COCOTB_FST); \
	else \
		$(WAVEFORM_VIEWER) $(_COCOTB_FST); \
	fi
.PHONY: sim-view-cocotb

# The RTL has no `timescale, and without one Icarus Verilog counts in seconds and the counter never sees a clock edge.
# +timescale+ gives every module without a `timescale the one of the Verilog testbench.
define _BUILD_RTL_VVP
mkdir -p $(XSCHEM_TB_DIR)/simulations
echo '+timescale+1ns/1ps' > $(XSCHEM_TB_DIR)/simulations/timescale.f
iverilog -g2012 -DSIM -s $(CELL) -c $(XSCHEM_TB_DIR)/simulations/timescale.f -o $(_RTL_VVP) $(_SIM_SRCS)
endef

build-rtl-xschem: ## Compile the RTL of CELL cell for sim-rtl-xschem with Icarus Verilog or Verilator and write the matching d_cosim model (usage: make build-rtl-xschem [CELL=<cellname>] [SIM=<icarus|verilator>])
	$(MAKE) symbol-check-rtl CELL=$(CELL)
ifeq ($(SIM),verilator)
# vlnggen takes the options after the --, and it names the library after the first .v source, hence the mv
	cd $(XSCHEM_TB_DIR)/simulations && rm -f $(_VLNGGEN_SO) && ngspice -- vlnggen -sv -DSIM --top-module $(CELL) $(abspath $(_SIM_SRCS))$(if $(filter-out $(CELL).so,$(_VLNGGEN_SO)), && mv $(_VLNGGEN_SO) $(CELL).so)
	echo '.model $(CELL)_rtl d_cosim simulation="./$(CELL).so"' > $(XSCHEM_TB_DIR)/simulations/$(CELL)_rtl.model
else ifeq ($(SIM),icarus)
	echo '.model $(CELL)_rtl d_cosim simulation="ivlng" sim_args=["$(CELL).vvp"]' > $(XSCHEM_TB_DIR)/simulations/$(CELL)_rtl.model
else
	$(error build-rtl-xschem needs SIM=icarus or SIM=verilator, not SIM=$(SIM))
endif
.PHONY: build-rtl-xschem

sim-rtl-xschem: ## Run RTL simulation of CELL cell with Xschem in batch mode, the RTL runs in Icarus Verilog or Verilator inside ngspice (usage: make sim-rtl-xschem [CELL=<cellname>] [TB_RTL=<testbenchname>] [SIM=<icarus|verilator>])
	$(MAKE) build-rtl-xschem
	mkdir -p $(SIM_PLOT_DIR)/data
	rm -f $(XSCHEM_TB_DIR)/simulations/$(TB_RTL).spice
	cd $(XSCHEM_TB_DIR) && xschem -r -x -q --rcfile xschemrc --command ' \
		xschem set netlist_type spice; \
		set netlist_dir $(abspath $(XSCHEM_TB_DIR)/simulations); \
		xschem save; \
		xschem netlist \
	' $(TB_RTL).sch
	test -s $(XSCHEM_TB_DIR)/simulations/$(TB_RTL).spice
	cd $(XSCHEM_TB_DIR)/simulations && ngspice -b $(TB_RTL).spice
.PHONY: sim-rtl-xschem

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

sim-all: ## Simulate the macro (RTL Verilog + RTL cocotb + RTL Xschem + GL/timed GL cocotb and its overclock check + GL cocotb power + GL Xschem for counter_top)
	$(MAKE) sim-rtl-verilog
	$(MAKE) sim-rtl-cocotb
	$(MAKE) sim-rtl-xschem
	$(MAKE) sim-gl-cocotb
	$(MAKE) sim-gl-sdf-cocotb-overclock
	$(MAKE) sim-gl-sdf-cocotb
	$(MAKE) sim-gl-power-cocotb
	$(MAKE) sim-gl-xschem
.PHONY: sim-all
# ================================================================================================


# LibreLane Targets
librelane: ## Run LibreLane with Magic and KLayout DRC checks.
	librelane $(LIBRELANE_DIR)/config.yaml --pdk ${PDK} --pdk-root ${PDK_ROOT} --manual-pdk --save-views-to $(FLOW_FINAL_DIR)/
.PHONY: librelane

librelane-nodrc: ## Run LibreLane without DRC checks
	librelane $(LIBRELANE_DIR)/config.yaml --pdk ${PDK} --pdk-root ${PDK_ROOT} --manual-pdk --save-views-to $(FLOW_FINAL_DIR)/ --skip KLayout.DRC --skip Magic.DRC
.PHONY: librelane-nodrc

librelane-magicdrc: ## Run LibreLane with only Magic DRC checks
	librelane $(LIBRELANE_DIR)/config.yaml --pdk ${PDK} --pdk-root ${PDK_ROOT} --manual-pdk --save-views-to $(FLOW_FINAL_DIR)/ --skip KLayout.DRC
.PHONY: librelane-magicdrc

librelane-klayoutdrc: ## Run LibreLane with only KLayout DRC checks
	librelane $(LIBRELANE_DIR)/config.yaml --pdk ${PDK} --pdk-root ${PDK_ROOT} --manual-pdk --save-views-to $(FLOW_FINAL_DIR)/ --skip Magic.DRC
.PHONY: librelane-klayoutdrc

librelane-synth: ## Run LibreLane up to synthesis and its checks (lint, Yosys, unmapped cells), a quick check of the RTL
	librelane $(LIBRELANE_DIR)/config.yaml --pdk ${PDK} --pdk-root ${PDK_ROOT} --manual-pdk --to Checker.YosysSynthChecks
.PHONY: librelane-synth

librelane-openroad: ## Open the last LibreLane run in OpenROAD GUI
	librelane $(LIBRELANE_DIR)/config.yaml --pdk ${PDK} --pdk-root ${PDK_ROOT} --manual-pdk --last-run --flow OpenInOpenROAD
.PHONY: librelane-openroad

librelane-klayout: ## Open the last LibreLane run in KLayout
	librelane $(LIBRELANE_DIR)/config.yaml --pdk ${PDK} --pdk-root ${PDK_ROOT} --manual-pdk --last-run --flow OpenInKLayout
.PHONY: librelane-klayout
# ================================================================================================


# Copy Targets
# What copy-reports writes, and the summary of the same run: removed first, once the run has its final metrics, so that a copy that stops leaves no report of an earlier run
_RUN_REPORTS := yosys_synth_check.rpt yosys_pre_techmap.rpt yosys_post_dff.rpt stat.rpt antenna_violations.rpt antenna_summary.rpt stapostpnr_summary.rpt stapostpnr_*_power.rpt irdrop.rpt drc.magic.rpt drc.klayout.json lvs.netgen.rpt manufacturability.rpt metrics.json metrics.csv run_summary.txt

copy-reports: ## Copy yosys, antenna, STA, power, IR-drop, DRC, LVS and manufacturability reports and the metrics of the last LibreLane run to verification/, a DRC report only from a run with its step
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

# The pins above the maximum slew and capacitance in the worst corner. LibreLane and sak-run-summary.py do not fail on them, so the summary only shows the counts.
_ELECTRICAL_COUNTS := "Warnings (worst corner): max_slew \(.design__max_slew_violation__count // "-"), max_cap \(.design__max_cap_violation__count // "-")"

run-summary: ## Summarize the last LibreLane run (timing, checks, area, step run times, max slew and max cap counts) in verification/run_summary.txt with sak-run-summary.py, fails on a finding
	mkdir -p $(REPORT_DIR)/
	sak-run-summary.py --max 0 $(LIBRELANE_DIR)/runs/${RUN_TAG} > $(REPORT_DIR)/run_summary.txt; status=$$?; \
	metrics=$(LIBRELANE_DIR)/runs/${RUN_TAG}/final/metrics.json; \
	if [ -f "$$metrics" ]; then jq -r '$(_ELECTRICAL_COUNTS)' "$$metrics" >> $(REPORT_DIR)/run_summary.txt; fi; \
	cat $(REPORT_DIR)/run_summary.txt; exit $$status
.PHONY: run-summary

copy-final: ## Copy final output gds, lef, lib, nl, pnl, sdc, sdf, spef, and vh folders from the last LibreLane run to final/
	rm -rf $(FINAL_DIR)/
	mkdir -p $(FINAL_DIR)/
	cp -r $(FLOW_FINAL_DIR)/gds  $(FINAL_DIR)/gds
	cp -r $(FLOW_FINAL_DIR)/lef  $(FINAL_DIR)/lef
	cp -r $(FLOW_FINAL_DIR)/lib  $(FINAL_DIR)/lib
	cp -r $(FLOW_FINAL_DIR)/nl   $(FINAL_DIR)/nl
	cp -r $(FLOW_FINAL_DIR)/pnl  $(FINAL_DIR)/pnl
	cp -r $(FLOW_FINAL_DIR)/sdc  $(FINAL_DIR)/sdc
	cp -r $(FLOW_FINAL_DIR)/sdf  $(FINAL_DIR)/sdf
	cp -r $(FLOW_FINAL_DIR)/spef $(FINAL_DIR)/spef
	cp -r $(FLOW_FINAL_DIR)/vh   $(FINAL_DIR)/vh
.PHONY: copy-final

copy-netlist: ## Copy final output spice, pnl and nl netlists from the last LibreLane run to netlist/
	rm -rf $(NET_SPICE_DIR)/
	mkdir -p $(NET_SPICE_DIR)/
	cp -r $(FLOW_FINAL_DIR)/spice/${TOP}.spice $(NET_SPICE_DIR)/${TOP}.spice

	rm -rf $(NET_PNL_DIR)/
	mkdir -p $(NET_PNL_DIR)/
	cp -r $(FLOW_FINAL_DIR)/pnl/${TOP}.pnl.v $(NET_PNL_DIR)/${TOP}.pnl.v

	rm -rf $(NET_NL_DIR)/
	mkdir -p $(NET_NL_DIR)/
	cp -r $(FLOW_FINAL_DIR)/nl/${TOP}.nl.v $(NET_NL_DIR)/${TOP}.nl.v
.PHONY: copy-netlist

copy-render: ## Copy macro render from the last LibreLane run to render/img/
	mkdir -p $(RENDER_IMG_DIR)/
	cp -r $(FLOW_FINAL_DIR)/render/${TOP}.png $(RENDER_IMG_DIR)/${TOP}_librelane.png
.PHONY: copy-render
# ================================================================================================


# Render Targets
render-gds: ## Render images from the final GDS using sak-render.py
	mkdir -p $(RENDER_IMG_DIR)/
	sak-render.py -t ihp-sg13g2 -w 2048 -s 4 -o $(RENDER_IMG_DIR)/${TOP} $(FINAL_DIR)/gds/${TOP}.gds
.PHONY: render-gds

render-rtl: ## Draw the RTL of CELL cell as a schematic in render/img/<CELL>_rtl.svg using sak-net2svg.py (usage: make render-rtl [CELL=<cellname>])
	mkdir -p $(RENDER_IMG_DIR)/ $(XSCHEM_TB_DIR)/simulations
# sak-net2svg.py reads one HDL file, so this one includes the sources
	printf '`include "%s"\n' $(abspath $(MODULES_SIM)) > $(XSCHEM_TB_DIR)/simulations/$(CELL)_rtl.sv
	sak-net2svg.py $(XSCHEM_TB_DIR)/simulations/$(CELL)_rtl.sv $(RENDER_IMG_DIR)/$(CELL)_rtl.svg $(CELL) -- --expand all
.PHONY: render-rtl

render-netlist: ## Draw the gate-level netlist of CELL cell as a schematic in render/img/<CELL>_netlist.svg using sak-net2svg.py (usage: make render-netlist [CELL=<cellname>])
	mkdir -p $(RENDER_IMG_DIR)/ $(XSCHEM_TB_DIR)/simulations
# The Liberty file gives the pins of the standard cells, opt_clean removes the cells that drive nothing, such as fill cells
	yosys -q -p "read_liberty -lib $(LEC_LIB); read_verilog $(NET_NL_DIR)/$(CELL).nl.v; hierarchy -check -top $(CELL); opt_clean; write_json $(XSCHEM_TB_DIR)/simulations/$(CELL)_netlist.json"
	sak-net2svg.py $(XSCHEM_TB_DIR)/simulations/$(CELL)_netlist.json $(RENDER_IMG_DIR)/$(CELL)_netlist.svg $(CELL)
.PHONY: render-netlist
# ================================================================================================


# Xschem Symbol Targets
symbol-gl: ## Scaffold <CELL>.sym for a new macro, once, from the powered netlist ports (usage: make symbol-gl [CELL=<cellname>] [FORCE=1])
	python3 $(SCRIPTS_DIR)/verilog2sym.py $(NET_PNL_DIR)/$(CELL).pnl.v $(XSCHEM_SCH_DIR)/$(CELL).sym $(if $(FORCE),--force)
.PHONY: symbol-gl

symbol-check-gl: ## Check <CELL>.sym against the powered netlist ports, runs inside generate-xspice (usage: make symbol-check-gl [CELL=<cellname>])
	python3 $(SCRIPTS_DIR)/verilog2sym.py $(NET_PNL_DIR)/$(CELL).pnl.v $(XSCHEM_SCH_DIR)/$(CELL).sym --check
.PHONY: symbol-check-gl

symbol-rtl: ## Scaffold <CELL>_rtl.sym for a new macro, once, from the RTL ports (usage: make symbol-rtl [CELL=<cellname>] [FORCE=1])
	$(_BUILD_RTL_VVP)
	python3 $(SCRIPTS_DIR)/verilog2sym.py $(_RTL_VVP) $(XSCHEM_SCH_DIR)/$(CELL)_rtl.sym --rtl $(if $(FORCE),--force)
.PHONY: symbol-rtl

symbol-check-rtl: ## Check <CELL>_rtl.sym against the RTL ports, runs inside build-rtl-xschem (usage: make symbol-check-rtl [CELL=<cellname>])
	$(_BUILD_RTL_VVP)
	python3 $(SCRIPTS_DIR)/verilog2sym.py $(_RTL_VVP) $(XSCHEM_SCH_DIR)/$(CELL)_rtl.sym --rtl --check
.PHONY: symbol-check-rtl
# ================================================================================================


# Generate XSPICE Target
generate-xspice: ## Generate XSPICE model from the LibreLane-extracted SPICE netlist
	$(MAKE) symbol-check-gl CELL=$(TOP)
	mkdir -p $(XSPICE_DIR)
	python3 $(SCRIPTS_DIR)/spi2xspice.py $(PDK_ROOT)/$(PDK)/libs.ref/sg13g2_stdcell/lib/sg13g2_stdcell_typ_1p50V_25C.lib.gz -io_time=500p -time=50p -idelay=5p -odelay=50p -cload=250f $(NET_SPICE_DIR)/${TOP}.spice $(XSPICE_DIR)/${TOP}.xspice
	sak-pin-reorder.py $(XSCHEM_SCH_DIR)/${TOP}.sym $(XSPICE_DIR)/${TOP}.xspice --format xspice
.PHONY: generate-xspice
# ================================================================================================


# Build Targets
build-fpga: ## Build target for FPGA usage
	@$(MAKE) -C fpga all
.PHONY: build-fpga

build-top: ## Build macro (run LibreLane with KLayout & Magic DRC checks, copy reports, copy final files, copy netlists, generate XSPICE model, copy render, render final GDS, and summarize the run)
	$(MAKE) librelane
	$(MAKE) copy-reports
	$(MAKE) copy-final
	$(MAKE) copy-netlist
	$(MAKE) generate-xspice
	$(MAKE) copy-render
	$(MAKE) render-gds
	$(MAKE) run-summary
#	$(MAKE) librelane-openroad
.PHONY: build-top
# ================================================================================================


# DRC & LVS Verification Targets
# The LibreLane flow already includes DRC and LVS checks with Magic and KLayout, and they are saved in the verification/ folder.
# ================================================================================================


# PEX Targets
symbol-pex: ## Build the Xschem PEX symbol <CELL>_pex.sym from <CELL>.sym (usage: make symbol-pex [CELL=<cellname>])
	@if [ ! -f $(XSCHEM_SCH_DIR)/$(CELL).sym ]; then \
		echo "No symbol $(XSCHEM_SCH_DIR)/$(CELL).sym found, skipping PEX symbol generation."; \
	else \
		sed 's/type=subcircuit/type=primitive/' $(XSCHEM_SCH_DIR)/$(CELL).sym > $(XSCHEM_SCH_DIR)/$(CELL)_pex.sym; \
		if ! grep -q 'type=primitive' $(XSCHEM_SCH_DIR)/$(CELL)_pex.sym; then \
			rm -f $(XSCHEM_SCH_DIR)/$(CELL)_pex.sym; \
			echo "ERROR: $(XSCHEM_SCH_DIR)/$(CELL).sym declares neither type=subcircuit nor type=primitive!"; \
			exit 1; \
		fi; \
		echo "Wrote $(XSCHEM_SCH_DIR)/$(CELL)_pex.sym (copy of $(CELL).sym with type=primitive)."; \
	fi
.PHONY: symbol-pex

klayout-pex: ## Run Parasitic Extraction with the KPEX 2.5D engine on the final GDS (usage: make klayout-pex [CELL=<cellname>] [EXT_MODE=<1|2|3>] [KPEX_REDUCE=<none|floating|ticer>] [PEX_SUB_NET=<net>])
	@if [ ! -f $(LAY_DIR)/$(CELL).gds ]; then \
		echo "No layout $(LAY_DIR)/$(CELL).gds found. Run 'make build-top' (or 'make copy-final') first."; \
		exit 1; \
	fi
	mkdir -p $(NET_PEX_DIR)
	$(MAKE) symbol-pex CELL=$(CELL)
#	LibreLane's netlist keeps the standard cells as empty black boxes, so kpex gets their transistors from the CDL of the PDK.
	{ cat $(PDK_ROOT)/$(PDK)/libs.ref/sg13g2_stdcell/cdl/sg13g2_stdcell.cdl; sed '/^\* Black-box entry/,/^\.ends/d' $(NET_SPICE_DIR)/$(CELL).spice; } > $(NET_PEX_DIR)/$(CELL)_kpex_schematic.spice
	sak-pex.sh -d -k -m $(EXT_MODE) -n $(CELL)_pex -R $(KPEX_REDUCE) -g "$(PEX_SUB_NET)" -S $(NET_PEX_DIR)/$(CELL)_kpex_schematic.spice -w $(NET_PEX_DIR) $(LAY_DIR)/$(CELL).gds
	mv $(NET_PEX_DIR)/$(CELL).pex.spice $(NET_PEX_DIR)/$(CELL)_klayout_pex_$(EXT_MODE).spice
	rm -f $(NET_PEX_DIR)/$(CELL)_kpex_schematic.spice
	@if [ -f $(XSCHEM_SCH_DIR)/$(CELL)_pex.sym ]; then \
		echo "Reordering pins in $(CELL)_klayout_pex_$(EXT_MODE).spice to match $(CELL)_pex.sym..."; \
		sak-pin-reorder.py $(XSCHEM_SCH_DIR)/$(CELL)_pex.sym $(NET_PEX_DIR)/$(CELL)_klayout_pex_$(EXT_MODE).spice --format spice; \
	else \
		echo "No symbol $(XSCHEM_SCH_DIR)/$(CELL)_pex.sym found, skipping pin reorder."; \
	fi
	python3 $(SCRIPTS_DIR)/check_pex_ports.py $(NET_PEX_DIR)/$(CELL)_klayout_pex_$(EXT_MODE).spice
.PHONY: klayout-pex

magic-pex: ## Run Parasitic Extraction with Magic on the final GDS (usage: make magic-pex [CELL=<cellname>] [EXT_MODE=<1|2|3>] [CTHRESH=<fF>] [THRESHOLD=<mOhm>] [MINRES=<mOhm>] [MINDELAY=<ps>])
	@if [ ! -f $(LAY_DIR)/$(CELL).gds ]; then \
		echo "No layout $(LAY_DIR)/$(CELL).gds found. Run 'make build-top' (or 'make copy-final') first."; \
		exit 1; \
	fi
	mkdir -p $(NET_PEX_DIR)
	$(MAKE) symbol-pex CELL=$(CELL)
	sak-pex.sh -d -m $(EXT_MODE) -n $(CELL)_pex -c $(CTHRESH) -t $(THRESHOLD) -r $(MINRES) -y $(MINDELAY) -w $(NET_PEX_DIR) $(LAY_DIR)/$(CELL).gds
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


# Logic Equivalence Check Targets
LEC_DIR := flow/eqy
LEC_LIB := $(PDK_ROOT)/$(PDK)/libs.ref/sg13g2_stdcell/lib/sg13g2_stdcell_typ_1p20V_25C.lib.gz

lec: ## Prove the gate-level netlist equivalent to the RTL with EQY (usage: make lec [LEC_NETLIST=<netlist>])
	@if [ ! -f $(LEC_NETLIST) ]; then \
		echo "No netlist $(LEC_NETLIST) found. Run 'make build-top' (or 'make copy-final') first."; \
		exit 1; \
	fi
#	Deleted before eqy starts, so that lec-mutant never reads the verdicts of an earlier run
	rm -rf $(LEC_DIR)/work
	ln -sf $(abspath $(LEC_NETLIST)) $(LEC_DIR)/gate.nl.v
	ln -sf $(LEC_LIB) $(LEC_DIR)/stdcell.lib.gz
	cd $(LEC_DIR) && eqy -f -d work $(TOP).eqy
.PHONY: lec

lec-mutant: ## Check that lec catches a difference: change one cell and one clock pin in copies of the netlist and expect lec to fail on each
	sed '0,/sg13g2_nand2_1 /s//sg13g2_nor2_1 /' $(LEC_NETLIST) > $(LEC_DIR)/mutant_cell.nl.v
#	A macro without an enable_i port clocks the flop from an undriven net, which lec fails as well
	sed '0,/\.CLK([^)]*)/s//.CLK(enable_i)/' $(LEC_NETLIST) > $(LEC_DIR)/mutant_clock.nl.v
#	Only a partition's own FAIL counts: lec also exits non-zero when it never ran a proof
	@for m in cell clock; do \
		if cmp -s $(LEC_NETLIST) $(LEC_DIR)/mutant_$$m.nl.v; then \
			echo "lec-mutant: nothing to change for the $$m mutant in $(LEC_NETLIST)"; \
			exit 1; \
		fi; \
		$(MAKE) --no-print-directory lec LEC_NETLIST=$(LEC_DIR)/mutant_$$m.nl.v || true; \
		if grep -qx FAIL $(LEC_DIR)/work/strategies/*/sby/status 2>/dev/null; then \
			echo "lec-mutant: PASS, lec found the $$m mutant"; \
		else \
			echo "lec-mutant: FAIL, no partition failed on the $$m mutant: lec proved it equivalent or never ran a proof"; \
			exit 1; \
		fi; \
	done
#	Points gate.nl.v back at LEC_NETLIST for an eqy run by hand
	ln -sf $(abspath $(LEC_NETLIST)) $(LEC_DIR)/gate.nl.v
.PHONY: lec-mutant
# ================================================================================================


# Via Redundancy and Current Density Targets
check-via-redundancy: ## Report the single cuts whose failure opens a net of the CELL cell's final GDS, the standard cells as black boxes, a report that never fails (usage: make check-via-redundancy [CELL=<cellname>])
	mkdir -p $(VIA_RPT_DIR)
	sak-via-redundancy.py -w $(VIA_RPT_DIR) -b 'sg13g2_*' $(LAY_DIR)/$(CELL).gds
.PHONY: check-via-redundancy

# The current view takes the power at the fast corner and the highest supply of the library, the worst case of the current limits
CURRENT_LIBS := $(PDK_ROOT)/$(PDK)/libs.ref/sg13g2_stdcell/lib/sg13g2_stdcell_fast_1p65V_m40C.lib.gz
CURRENT_VDD  := 1.65
CURRENT_RPT  := $(REPORT_DIR)/sim_gl_power_cocotb_fast.rpt

current-view: ## Write the current view final/current/<TOP>.yaml, the supply current from the OpenSTA power of the gate-level cocotb simulation at the fast corner
	$(MAKE) sim-gl-power-cocotb POWER_LIBS="$(CURRENT_LIBS)" POWER_RPT=$(CURRENT_RPT)
	mkdir -p $(CURRENT_DIR)
	sak-current-density.py view -o $(CURRENT_DIR)/$(TOP).yaml --gds $(LAY_DIR)/$(TOP).gds \
		--source "sim-gl-power-cocotb with $(notdir $(CURRENT_LIBS)): OpenSTA total power over $(CURRENT_VDD) V, VSS returns it" \
		--sta-power $(CURRENT_RPT) --supply VDD=$(CURRENT_VDD) --ground VSS
.PHONY: current-view

check-current-density: ## Check the DC current of the CELL cell's final GDS against the PDK limits from its current view, the standard cells as black boxes, a net the screen cannot clear stays unresolved (usage: make check-current-density [CELL=<cellname>])
	mkdir -p $(CURRENT_RPT_DIR)
	sak-current-density.py check -w $(CURRENT_RPT_DIR) -v $(CURRENT_DIR)/$(CELL).yaml --black-box 'sg13g2_*' $(LAY_DIR)/$(CELL).gds
.PHONY: check-current-density
# ================================================================================================


# Lint, Build, Verify and Simulate All Target
all: ## Lint, build, verify and simulate the macro
	$(MAKE) lint-verilog-all
	$(MAKE) build-fpga
	$(MAKE) build-top
	$(MAKE) lec
	$(MAKE) lec-mutant
	$(MAKE) magic-pex
#	$(MAKE) klayout-pex
	$(MAKE) sim-all
	$(MAKE) check-via-redundancy
	$(MAKE) current-view
	$(MAKE) check-current-density
.PHONY: all
# ================================================================================================


# Clean Target
clean: ## Delete all generated files and folders (LibreLane runs, final, netlists, render, reports, simulation and FPGA outputs)
	rm -rf $(LIBRELANE_DIR)/runs $(FLOW_FINAL_DIR) $(LEC_DIR)/work $(LEC_DIR)/gate.nl.v $(LEC_DIR)/stdcell.lib.gz $(LEC_DIR)/mutant_*.nl.v
	rm -rf $(FINAL_DIR)
	rm -rf $(NET_NL_DIR) $(NET_PNL_DIR) $(NET_SPICE_DIR) $(XSPICE_DIR) $(NET_PEX_DIR)
	rm -rf $(RENDER_IMG_DIR)
	rm -rf $(REPORT_DIR)
	rm -rf $(XSCHEM_SCH_DIR)/simulations $(XSCHEM_TB_DIR)/simulations
	rm -rf $(SIM_PLOT_DIR)/data $(SIM_PLOT_DIR)/figures $(SIM_PLOT_DIR)/__pycache__
	rm -rf $(COCOTB_DIR)/sim_build
	rm -rf $(SCRIPTS_DIR)/__pycache__ $(COCOTB_DIR)/__pycache__
	rm -f $(VERILOG_TB_DIR)/*.vcd
	$(MAKE) -C fpga clean
.PHONY: clean
# ================================================================================================
