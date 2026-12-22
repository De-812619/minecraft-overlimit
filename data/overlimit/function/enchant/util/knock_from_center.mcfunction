execute facing entity @n[tag=overlimit.kb_center] feet positioned ^ ^0.25 ^-2.0 if block ~ ~ ~ #minecraft:replaceable if block ~ ~1 ~ #minecraft:replaceable run return run tp @s ~ ~ ~
execute facing entity @n[tag=overlimit.kb_center] feet positioned ^ ^0.25 ^-1.2 if block ~ ~ ~ #minecraft:replaceable if block ~ ~1 ~ #minecraft:replaceable run return run tp @s ~ ~ ~
execute facing entity @n[tag=overlimit.kb_center] feet positioned ^ ^0.25 ^-0.6 if block ~ ~ ~ #minecraft:replaceable if block ~ ~1 ~ #minecraft:replaceable run return run tp @s ~ ~ ~

execute at @s if block ~ ~1 ~ #minecraft:replaceable run tp @s ~ ~0.35 ~

execute at @s unless block ~ ~ ~ #minecraft:replaceable if block ~ ~1 ~ #minecraft:replaceable if block ~ ~2 ~ #minecraft:replaceable run tp @s ~ ~1 ~
execute at @s unless block ~ ~ ~ #minecraft:replaceable if block ~ ~1 ~ #minecraft:replaceable if block ~ ~2 ~ #minecraft:replaceable run tp @s ~ ~1 ~
