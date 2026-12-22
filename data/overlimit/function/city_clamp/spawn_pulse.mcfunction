scoreboard players set #cc_spawn_t overlimit.const 0
overlimit event_mobs cc_alive
execute if score #cc_alive overlimit.const >= #cc_cap overlimit.const run return fail
function overlimit:city_clamp/try_spawn_players
overlimit event_mobs cc_alive
execute if score #cc_alive overlimit.const >= #cc_cap overlimit.const run return fail
function overlimit:city_clamp/try_spawn_players
