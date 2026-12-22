execute unless block ~ ~ ~ #minecraft:replaceable run return fail
execute unless block ~ ~1 ~ #minecraft:replaceable run return fail
summon minecraft:endermite ~0.5 ~ ~0.5 {Tags:["overlimit.cc_wave","overlimit.cc_new"],PersistenceRequired:1b}
execute store success score #cc_got overlimit.const if entity @e[type=minecraft:endermite,tag=overlimit.cc_new,limit=1,distance=..4]
execute if score #cc_got overlimit.const matches 0 run return fail
execute as @e[type=minecraft:endermite,tag=overlimit.cc_new,limit=1,distance=..4] at @s run function overlimit:city_clamp/mark_mob
execute if entity @e[type=minecraft:endermite,tag=overlimit.cc_new,limit=1,distance=..4] run kill @e[type=minecraft:endermite,tag=overlimit.cc_new,limit=1,distance=..4]
execute if entity @e[type=minecraft:endermite,tag=overlimit.cc_new,limit=1,distance=..4] run return fail
scoreboard players add #cc_spawned overlimit.const 1
return 1
