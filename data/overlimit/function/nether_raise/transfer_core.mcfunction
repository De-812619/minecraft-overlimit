scoreboard players add #nr_dbg_xfer overlimit.const 1
effect clear @a[tag=overlimit.nr_core] minecraft:glowing
tag @a remove overlimit.nr_core
function overlimit:nether_raise/assign_core
