execute unless loaded ~ ~ ~ run return fail
execute if score #cc_spawned overlimit.const >= #cc_budget overlimit.const run return fail
execute if score #cc_alive overlimit.const >= #cc_cap overlimit.const run return fail
# 足元が固体、足元マスと頭上が立てる空気。溶岩・ポータルは不可。
execute if block ~ ~-1 ~ #minecraft:replaceable run return fail
execute unless block ~ ~ ~ #minecraft:replaceable run return fail
execute unless block ~ ~1 ~ #minecraft:replaceable run return fail
execute if block ~ ~ ~ minecraft:lava run return fail
execute if block ~ ~1 ~ minecraft:lava run return fail
execute if block ~ ~-1 ~ minecraft:lava run return fail
execute if block ~ ~ ~ minecraft:nether_portal run return fail
execute if block ~ ~1 ~ minecraft:nether_portal run return fail
# 最寄プレイヤーと同じマス（水平 1 以内）には出さない
scoreboard players set #cc_near_lim overlimit.const 1
execute if function overlimit:city_clamp/near_ok run return fail
# 最寄プレイヤーから水平 16 超なら出さない
scoreboard players set #cc_near_lim overlimit.const 16
execute unless function overlimit:city_clamp/near_ok run return fail

execute if score #cc_phase overlimit.const matches 2 run scoreboard players operation #cc_shul_cap overlimit.const = #cc_shul2 overlimit.const
execute if score #cc_phase overlimit.const matches 3 run scoreboard players operation #cc_shul_cap overlimit.const = #cc_shul3 overlimit.const
execute if score #cc_phase overlimit.const matches 2.. if score #cc_shul_n overlimit.const < #cc_shul_cap overlimit.const store result score #cc_shul_roll overlimit.const run random value 0..99
execute if score #cc_phase overlimit.const matches 2.. if score #cc_shul_n overlimit.const < #cc_shul_cap overlimit.const if score #cc_shul_roll overlimit.const matches 0..12 run function overlimit:city_clamp/summon_shulker
execute if score #cc_alive overlimit.const >= #cc_cap overlimit.const run return fail
execute if score #cc_spawned overlimit.const >= #cc_budget overlimit.const run return fail

execute store result score #cc_kind overlimit.const run random value 0..99
execute if score #cc_phase overlimit.const matches 1 if score #cc_kind overlimit.const matches 0..49 run return run function overlimit:city_clamp/summon_endermite
execute if score #cc_phase overlimit.const matches 1 if score #cc_kind overlimit.const matches 50..79 run return run function overlimit:city_clamp/summon_stray
execute if score #cc_phase overlimit.const matches 1 if score #cc_kind overlimit.const matches 80..99 run return run function overlimit:city_clamp/summon_phantom
execute if score #cc_phase overlimit.const matches 2 if score #cc_kind overlimit.const matches 0..29 run return run function overlimit:city_clamp/summon_endermite
execute if score #cc_phase overlimit.const matches 2 if score #cc_kind overlimit.const matches 30..54 run return run function overlimit:city_clamp/summon_stray
execute if score #cc_phase overlimit.const matches 2 if score #cc_kind overlimit.const matches 55..79 run return run function overlimit:city_clamp/summon_phantom
execute if score #cc_phase overlimit.const matches 2 if score #cc_kind overlimit.const matches 80..99 run return run function overlimit:city_clamp/summon_breeze
execute if score #cc_phase overlimit.const matches 3 if score #cc_kind overlimit.const matches 0..19 run return run function overlimit:city_clamp/summon_endermite
execute if score #cc_phase overlimit.const matches 3 if score #cc_kind overlimit.const matches 20..39 run return run function overlimit:city_clamp/summon_stray
execute if score #cc_phase overlimit.const matches 3 if score #cc_kind overlimit.const matches 40..59 run return run function overlimit:city_clamp/summon_phantom
execute if score #cc_phase overlimit.const matches 3 if score #cc_kind overlimit.const matches 60..99 run return run function overlimit:city_clamp/summon_breeze
return fail
