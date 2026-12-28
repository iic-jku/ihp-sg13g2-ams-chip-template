#!/bin/bash
# SPDX-FileCopyrightText: 2026 Simon Dorrer and Harald Pretl
# SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1
# Description: Test of check_pex_ports.py, run by make regression: the node between devices in series is
# driven, so an unused pin passes, and every lost connection fails.
# Usage: test_check_pex_ports.sh <check_pex_ports.py> [<check_pex_ports.py> ...]

DIR=$(mktemp -d)
ERROR=0

# check <script> <name> <expected exit> <text the output has to contain> <netlist>
check() {
    local rc
    python3 "$1" "$5" > "$DIR/out.txt" 2>&1
    rc=$?
    if [ $rc -ne "$3" ] || ! grep -qF -- "$4" "$DIR/out.txt"; then
        echo "[ERROR] $1, $2: exit code $rc, expected $3 and '$4'"
        ERROR=1
    fi
}

# Pass: an unused pin C next to two NMOS in series, whose middle node is the source of both
cat > "$DIR/nand2.spice" <<'EOS'
.subckt nand2 A B C Y VDD VSS
X0 Y A VDD VDD sg13_lv_pmos w=1u l=0.13u
X1 VDD B Y VDD sg13_lv_pmos w=1u l=0.13u
X2 Y A a_1# VSS sg13_lv_nmos w=1u l=0.13u
X3 VSS B a_1# VSS sg13_lv_nmos w=1u l=0.13u
C0 C VSS 0.1f
.ends
EOS

# Pass: the same with two PMOS in series, whose middle node is the drain of both
cat > "$DIR/nor2.spice" <<'EOS'
.subckt nor2 A B C Y VDD VSS
X0 a_2# A VDD VDD sg13_lv_pmos w=2u l=0.13u
X1 a_2# B Y VDD sg13_lv_pmos w=2u l=0.13u
X2 Y A VSS VSS sg13_lv_nmos w=1u l=0.13u
X3 Y B VSS VSS sg13_lv_nmos w=1u l=0.13u
C0 C VSS 0.1f
.ends
EOS

# Pass: the same with two resistors in series, whose middle node is the same end of both
cat > "$DIR/rdiv.spice" <<'EOS'
.subckt rdiv A Y C VSS
X0 a_3# A VSS rppd l=20u w=1u
X1 a_3# Y VSS rppd l=20u w=1u
C0 C VSS 0.1f
.ends
EOS

# Fail: pin B cut from both its gates
cat > "$DIR/gate.spice" <<'EOS'
.subckt gate A B Y VDD VSS
X0 Y A VDD VDD sg13_lv_pmos w=1u l=0.13u
X1 VDD B.n1 Y VDD sg13_lv_pmos w=1u l=0.13u
X2 Y A a_1# VSS sg13_lv_nmos w=1u l=0.13u
X3 VSS B.n2 a_1# VSS sg13_lv_nmos w=1u l=0.13u
R0 B B.n9 10
.ends
EOS

# Fail: pin D cut from the drains of two NMOS in parallel, whose far ends share the net S
cat > "$DIR/parallel.spice" <<'EOS'
.subckt parallel D G S VSS
X0 D.t0 G S VSS sg13_lv_nmos w=1u l=0.13u
X1 D.t0 G S VSS sg13_lv_nmos w=1u l=0.13u
R0 D D.n9 10
.ends
EOS

# Fail: pin SUB cut from the bulk of two fingers
cat > "$DIR/bulk.spice" <<'EOS'
.subckt bulk D G S SUB
X0 D G S SUB.t0 sg13_lv_nmos w=1u l=0.13u
X1 D G S SUB.t0 sg13_lv_nmos w=1u l=0.13u
R0 SUB SUB.n9 10
.ends
EOS

# Fail: pin S cut from the source of one NMOS
cat > "$DIR/source.spice" <<'EOS'
.subckt source D G S VSS
X0 D G S.t0 VSS sg13_lv_nmos w=1u l=0.13u
R0 S S.n9 10
.ends
EOS

for script in "$@"; do
    check "$script" "NMOS in series" 0 "All ports are connected." "$DIR/nand2.spice"
    check "$script" "PMOS in series" 0 "All ports are connected." "$DIR/nor2.spice"
    check "$script" "resistors in series" 0 "All ports are connected." "$DIR/rdiv.spice"
    check "$script" "gates cut" 1 "port 'B' of subcircuit 'gate' reaches no device" "$DIR/gate.spice"
    check "$script" "parallel drains cut" 1 "port 'D' of subcircuit 'parallel' reaches no device" "$DIR/parallel.spice"
    check "$script" "bulk of two fingers cut" 1 "port 'SUB' of subcircuit 'bulk' reaches no device" "$DIR/bulk.spice"
    check "$script" "source cut" 1 "port 'S' of subcircuit 'source' reaches no device" "$DIR/source.spice"
done

rm -rf "$DIR"
if [ $ERROR -eq 0 ]; then
    echo "[INFO] All 7 cases passed in each copy of check_pex_ports.py."
fi
exit $ERROR
