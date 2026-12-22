tag @s add overlimit.kb_center
execute as @e[type=#overlimit:hostile,distance=..3,tag=!overlimit.kb_center] at @s run function overlimit:enchant/apocalypse/affect
tag @s remove overlimit.kb_center
particle minecraft:flame ~ ~1 ~ 1.2 0.4 1.2 0.02 30
