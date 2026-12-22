scoreboard players add #nr_dbg_pulse overlimit.const 1
scoreboard players set #nr_spawn_t overlimit.const 0
overlimit event_mobs nr_alive
execute if score #nr_alive overlimit.const >= #nr_cap overlimit.const run scoreboard players add #nr_dbg_cap overlimit.const 1
execute if score #nr_alive overlimit.const >= #nr_cap overlimit.const run return fail
function overlimit:nether_raise/try_spawn_players
overlimit event_mobs nr_alive
execute if score #nr_alive overlimit.const >= #nr_cap overlimit.const run scoreboard players add #nr_dbg_cap overlimit.const 1
execute if score #nr_alive overlimit.const >= #nr_cap overlimit.const run return fail
function overlimit:nether_raise/try_spawn_players
