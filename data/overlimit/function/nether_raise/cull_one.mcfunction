execute unless dimension minecraft:the_nether run return run function overlimit:nether_raise/drop_foreign
execute if entity @s[tag=overlimit.nr_ghast] run return fail
execute at @s if entity @a[tag=overlimit.in_nether,gamemode=!spectator,gamemode=!creative,distance=..32] run return fail
return run function overlimit:nether_raise/drop_far
