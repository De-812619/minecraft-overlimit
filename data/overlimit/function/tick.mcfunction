execute store result score #tick_now overlimit.const run time query gametime
execute if score #tick_now overlimit.const = #tick_at overlimit.const run return fail
scoreboard players operation #tick_at overlimit.const = #tick_now overlimit.const
schedule function overlimit:tick_loop 1t replace
scoreboard players set #bm_light_n overlimit.const 0

tag @a remove overlimit.in_bw
execute as @a at @s if dimension overlimit:blood_world run tag @s add overlimit.in_bw
tag @a remove overlimit.in_nether
execute as @a at @s if dimension minecraft:the_nether run tag @s add overlimit.in_nether
tag @a remove overlimit.in_end
execute as @a at @s if dimension minecraft:the_end run tag @s add overlimit.in_end
function overlimit:portal/tick

execute in minecraft:overworld run function overlimit:blood_moon/tick
execute in minecraft:overworld run function overlimit:nether_overflow/tick
execute in minecraft:the_nether run function overlimit:nether_raise/tick
execute in minecraft:the_end run function overlimit:city_clamp/tick
execute if entity @a[tag=overlimit.in_bw] in overlimit:blood_world run function overlimit:blood_world/tick
execute unless entity @a[tag=overlimit.in_bw] if score #bw_active overlimit.const matches 1 in overlimit:blood_world run function overlimit:blood_world/end_empty
execute unless entity @a[tag=overlimit.in_bw] if score #bw_clock overlimit.const matches 1 run function overlimit:blood_world/clock_pause

team join overlimit @a[team=!overlimit]
function overlimit:title/tick
