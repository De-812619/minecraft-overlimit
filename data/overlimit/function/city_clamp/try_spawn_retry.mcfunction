execute store result score #cc_dir overlimit.const run random value 0..7
scoreboard players set #cc_dleft overlimit.const 8
return run function overlimit:city_clamp/try_dirs
