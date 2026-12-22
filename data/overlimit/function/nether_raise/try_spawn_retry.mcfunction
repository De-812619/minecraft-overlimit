execute store result score #nr_dir overlimit.const run random value 0..7
scoreboard players set #nr_dleft overlimit.const 8
return run function overlimit:nether_raise/try_dirs
