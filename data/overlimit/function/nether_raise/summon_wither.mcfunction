execute unless block ~ ~ ~ #minecraft:replaceable run return fail
execute unless block ~ ~1 ~ #minecraft:replaceable run return fail
execute unless block ~ ~2 ~ #minecraft:replaceable run return fail
summon minecraft:wither_skeleton ~0.5 ~ ~0.5 {Tags:["overlimit.nr_wave","overlimit.nr_new"],PersistenceRequired:1b,CanPickUpLoot:0b}
execute store success score #nr_got overlimit.const if entity @e[type=minecraft:wither_skeleton,tag=overlimit.nr_new,limit=1,distance=..4]
execute if score #nr_got overlimit.const matches 0 run return fail
execute as @e[type=minecraft:wither_skeleton,tag=overlimit.nr_new,limit=1,distance=..4] at @s run function overlimit:nether_raise/mark_mob
execute if entity @e[type=minecraft:wither_skeleton,tag=overlimit.nr_new,limit=1,distance=..4] run kill @e[type=minecraft:wither_skeleton,tag=overlimit.nr_new,limit=1,distance=..4]
execute if entity @e[type=minecraft:wither_skeleton,tag=overlimit.nr_new,limit=1,distance=..4] run return fail
scoreboard players add #nr_spawned overlimit.const 1
return 1
