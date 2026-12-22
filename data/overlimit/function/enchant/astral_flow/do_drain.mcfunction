execute if score @s overlimit.astral.draincd matches 1.. run return fail
scoreboard players set @s overlimit.astral.draincd 8

scoreboard players set @s overlimit.astral.hunger_t 5
effect give @s minecraft:hunger 1 255 true

effect give @s minecraft:instant_health 1 4 true

particle minecraft:end_rod ~ ~1 ~ 0.4 0.8 0.4 0.03 20
playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 1 1.4
playsound minecraft:entity.player.burp player @s ~ ~ ~ 1 1
