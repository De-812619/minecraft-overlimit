# ネザー以外は枠に入れず消す。座標が近くても別次元なら戦闘に出さない。
execute unless dimension minecraft:the_nether run return run function overlimit:nether_raise/drop_foreign
# ガストは会場側の別枠。32 マスの外でも消さない。生存数には入らない。
execute if entity @s[tag=overlimit.nr_ghast] run return fail
# サバイバル／アドベンチャーから半径 32 以内は残す。それ以外は消す。
execute at @s if entity @a[tag=overlimit.in_nether,gamemode=!spectator,gamemode=!creative,distance=..32] run return fail
return run function overlimit:nether_raise/drop_far
