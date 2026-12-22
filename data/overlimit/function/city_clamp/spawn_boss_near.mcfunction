execute store result score #cc_dir overlimit.const run random value 0..7
scoreboard players set #cc_dleft overlimit.const 8
execute if function overlimit:city_clamp/spawn_boss_dirs run return 1
execute if function overlimit:city_clamp/spawn_boss_floor run return 1
return fail
