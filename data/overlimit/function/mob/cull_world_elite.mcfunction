execute if entity @s[tag=overlimit.structure] run return fail
execute if data entity @s {PersistenceRequired:1b} run return fail
execute if entity @a[gamemode=!spectator,distance=..128] run scoreboard players set @s overlimit.elite_idle 0
execute if entity @a[gamemode=!spectator,distance=..128] run return fail
execute unless entity @a[gamemode=!spectator,distance=..256] run return run function overlimit:blood_moon/despawn_one
scoreboard players add @s overlimit.elite_idle 1
execute if score @s overlimit.elite_idle matches 600.. run return run function overlimit:blood_moon/despawn_one
return fail
