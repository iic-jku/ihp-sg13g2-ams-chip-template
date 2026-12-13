# Written by sak-lvs.sh: the PDK setup, then the lines below.
source {/foss/pdks/ihp-sg13g2/libs.tech/netgen/ihp-sg13g2_setup.tcl}
foreach c [cells list -all -circuit1] { catch {property "-circuit1 $c" delete mm_ok} }
foreach c [cells list -all -circuit2] { catch {property "-circuit2 $c" delete mm_ok} }
source {/foss/designs/ihp-sg13g2-ams-chip-template/flow/lvs/netgen_setup.tcl}
