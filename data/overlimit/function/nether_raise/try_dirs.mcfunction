function overlimit:nether_raise/try_dir
execute if score #nr_sok overlimit.const matches 1 run return 1
scoreboard players add #nr_dir overlimit.const 1
execute if score #nr_dir overlimit.const matches 8.. run scoreboard players set #nr_dir overlimit.const 0
scoreboard players remove #nr_dleft overlimit.const 1
execute if score #nr_dleft overlimit.const matches 1.. run return run function overlimit:nether_raise/try_dirs
return fail
