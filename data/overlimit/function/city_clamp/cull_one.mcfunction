execute if entity @s[tag=overlimit.cc_boss] run return fail
scoreboard players set #cc_keep overlimit.const 0
execute store result score #cc_cx overlimit.const run data get entity @s Pos[0]
execute store result score #cc_cy overlimit.const run data get entity @s Pos[1]
execute store result score #cc_cz overlimit.const run data get entity @s Pos[2]
execute as @a[tag=overlimit.in_end,gamemode=!spectator,gamemode=!creative] run function overlimit:city_clamp/cull_keep
execute if score #cc_keep overlimit.const matches 1 run return fail
function overlimit:blood_moon/despawn_one
