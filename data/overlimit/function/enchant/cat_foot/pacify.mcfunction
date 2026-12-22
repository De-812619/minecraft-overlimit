execute unless entity @s[tag=overlimit.cat_pacify] run function overlimit:enchant/cat_foot/pacify_start

execute if entity @s[distance=..6] run data modify entity @s NoAI set value 1b
execute unless entity @s[distance=..6] run data modify entity @s NoAI set value 0b
