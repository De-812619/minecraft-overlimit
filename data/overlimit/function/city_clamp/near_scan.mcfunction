execute store result score #cc_cx overlimit.const run data get entity @s Pos[0]
execute store result score #cc_cz overlimit.const run data get entity @s Pos[2]
execute as @a[tag=overlimit.in_end,gamemode=!spectator,gamemode=!creative] run function overlimit:city_clamp/near_one
kill @s
