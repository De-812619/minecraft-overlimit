overlimit event_mobs cc_alive
execute as @a[tag=overlimit.in_end,gamemode=!spectator,gamemode=!creative] at @s run function overlimit:city_clamp/spawn_burst_player
