execute if entity @e[type=minecraft:marker,tag=overlimit.nr_reward_chest,distance=..0.8] if block ~ ~ ~ minecraft:chest run return run function overlimit:nether_raise/fill_chest
kill @e[type=minecraft:marker,tag=overlimit.nr_reward_chest,distance=..0.8]
execute if block ~ ~ ~ #overlimit:reward_chest_keep run return fail
execute unless block ~ ~ ~ #overlimit:reward_chest_ok run return fail
setblock ~ ~ ~ minecraft:chest
data merge block ~ ~ ~ {CustomName:{"translate": "overlimit.chest.nether_raise","color":"gold"}}
summon minecraft:marker ~ ~ ~ {Tags:["overlimit.nr_reward_chest"]}
return run function overlimit:nether_raise/fill_chest
