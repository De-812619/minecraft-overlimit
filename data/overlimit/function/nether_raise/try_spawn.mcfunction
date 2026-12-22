execute if score #nr_spawned overlimit.const >= #nr_budget overlimit.const run scoreboard players add #nr_dbg_budget overlimit.const 1
execute if score #nr_spawned overlimit.const >= #nr_budget overlimit.const run return fail
execute if score #nr_alive overlimit.const >= #nr_cap overlimit.const run scoreboard players add #nr_dbg_cap overlimit.const 1
execute if score #nr_alive overlimit.const >= #nr_cap overlimit.const run return fail
scoreboard players add #nr_dbg_try overlimit.const 1
execute store success score #nr_dbg_hit overlimit.const run function overlimit:nether_raise/try_spawn_retry
execute if score #nr_dbg_hit overlimit.const matches 0 run scoreboard players add #nr_dbg_miss overlimit.const 1
execute if score #nr_dbg_hit overlimit.const matches 1 run return 1
return fail
