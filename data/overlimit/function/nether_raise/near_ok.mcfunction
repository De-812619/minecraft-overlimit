scoreboard players set #nr_near_p overlimit.const 0
execute summon minecraft:marker run function overlimit:nether_raise/near_scan
execute if score #nr_near_p overlimit.const matches 1 run return 1
return fail
