# SPDX-FileCopyrightText: 2026 Simon Dorrer and Harald Pretl
# SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1

# Netgen setup lines of the top-level magic-lvs, sourced after the PDK setup (sak-lvs.sh --netgen-setup).
# The IO SPICE writes R next to w and l of a poly resistor, Magic writes w and l only.
foreach d {rppd rsil rhigh} { catch {property "-circuit2 $d" delete r} }
