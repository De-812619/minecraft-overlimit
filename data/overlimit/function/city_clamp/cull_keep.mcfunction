# @s = プレイヤー。モブ整数座標 #cc_cx/cy/cz が残す距離なら #cc_keep=1
execute store result score #cc_px overlimit.const run data get entity @s Pos[0]
execute store result score #cc_py overlimit.const run data get entity @s Pos[1]
execute store result score #cc_pz overlimit.const run data get entity @s Pos[2]
scoreboard players operation #cc_dx overlimit.const = #cc_px overlimit.const
scoreboard players operation #cc_dx overlimit.const -= #cc_cx overlimit.const
scoreboard players operation #cc_dy overlimit.const = #cc_py overlimit.const
scoreboard players operation #cc_dy overlimit.const -= #cc_cy overlimit.const
scoreboard players operation #cc_dz overlimit.const = #cc_pz overlimit.const
scoreboard players operation #cc_dz overlimit.const -= #cc_cz overlimit.const
execute if score #cc_dx overlimit.const matches ..-1 run scoreboard players operation #cc_dx overlimit.const *= #-1 overlimit.const
execute if score #cc_dy overlimit.const matches ..-1 run scoreboard players operation #cc_dy overlimit.const *= #-1 overlimit.const
execute if score #cc_dz overlimit.const matches ..-1 run scoreboard players operation #cc_dz overlimit.const *= #-1 overlimit.const
execute if score #cc_dx overlimit.const matches ..16 if score #cc_dz overlimit.const matches ..16 run scoreboard players set #cc_keep overlimit.const 1
execute if score #cc_dx overlimit.const matches ..25 if score #cc_dz overlimit.const matches ..25 if score #cc_dy overlimit.const matches ..8 run scoreboard players set #cc_keep overlimit.const 1
