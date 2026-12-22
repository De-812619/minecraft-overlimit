function overlimit:city_clamp/spawn_boss_dir
execute if score #cc_sok overlimit.const matches 1 run return 1
scoreboard players add #cc_dir overlimit.const 1
execute if score #cc_dir overlimit.const matches 8.. run scoreboard players set #cc_dir overlimit.const 0
scoreboard players remove #cc_dleft overlimit.const 1
execute if score #cc_dleft overlimit.const matches 1.. run return run function overlimit:city_clamp/spawn_boss_dirs
return fail
