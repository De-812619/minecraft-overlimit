# 最終エンダーマンは予算外。プレイヤーの足場付近に出す。出せなければ入場マーカーへ。
execute if score #cc_boss overlimit.const matches 1 run return fail
execute as @a[tag=overlimit.in_end,gamemode=!spectator,gamemode=!creative,limit=1,sort=random] at @s run function overlimit:city_clamp/spawn_boss_near
execute if entity @e[type=minecraft:enderman,tag=overlimit.cc_boss] run scoreboard players set #cc_boss overlimit.const 1
execute if entity @e[type=minecraft:enderman,tag=overlimit.cc_boss] run return 1
execute as @e[type=minecraft:marker,tag=overlimit.cc_target,limit=1] at @s positioned ~ ~1 ~ run function overlimit:city_clamp/summon_boss
execute if entity @e[type=minecraft:enderman,tag=overlimit.cc_boss] run scoreboard players set #cc_boss overlimit.const 1
return fail
