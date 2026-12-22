execute if score #cc_spawned overlimit.const >= #cc_budget overlimit.const run return fail
execute if score #cc_alive overlimit.const >= #cc_cap overlimit.const run return fail
return run function overlimit:city_clamp/try_spawn_retry
