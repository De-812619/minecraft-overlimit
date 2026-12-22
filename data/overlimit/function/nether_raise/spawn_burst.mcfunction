overlimit event_mobs nr_alive
execute as @a[tag=overlimit.in_nether,gamemode=!spectator,gamemode=!creative] at @s run function overlimit:nether_raise/spawn_burst_player
