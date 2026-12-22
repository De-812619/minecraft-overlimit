execute unless block ~ ~ ~ #minecraft:replaceable run return fail
execute unless block ~ ~1 ~ #minecraft:replaceable run return fail
summon minecraft:enderman ~0.5 ~ ~0.5 {Tags:["overlimit.cc_wave","overlimit.cc_boss","overlimit.cc_new"],PersistenceRequired:1b}
execute store success score #cc_got overlimit.const if entity @e[type=minecraft:enderman,tag=overlimit.cc_new,limit=1,distance=..4]
execute if score #cc_got overlimit.const matches 0 run return fail
execute as @e[type=minecraft:enderman,tag=overlimit.cc_new,limit=1,distance=..4] at @s run function overlimit:city_clamp/mark_boss
execute if entity @e[type=minecraft:enderman,tag=overlimit.cc_new,limit=1,distance=..4] run kill @e[type=minecraft:enderman,tag=overlimit.cc_new,limit=1,distance=..4]
execute if entity @e[type=minecraft:enderman,tag=overlimit.cc_new,limit=1,distance=..4] run return fail
return 1
