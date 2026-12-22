# scripts/gen_title_loot.py
scoreboard players add @s overlimit.tp.disa 1
scoreboard players operation #tier overlimit.const = @s overlimit.tp.disa
scoreboard players operation #row overlimit.const = #tier overlimit.const
scoreboard players remove #row overlimit.const 1
scoreboard players operation #row overlimit.const %= #10 overlimit.const
scoreboard players add #row overlimit.const 1
scoreboard players operation #disp overlimit.const = #tier overlimit.const
execute if score #disp overlimit.const > #20 overlimit.const run scoreboard players operation #disp overlimit.const = #20 overlimit.const
execute if score #tier overlimit.const matches 1..20 run function overlimit:title/grant_disaster
execute if score #row overlimit.const matches 1 run function overlimit:title/reward/disaster_1
execute if score #row overlimit.const matches 2 run function overlimit:title/reward/disaster_2
execute if score #row overlimit.const matches 3 run function overlimit:title/reward/disaster_3
execute if score #row overlimit.const matches 4 run function overlimit:title/reward/disaster_4
execute if score #row overlimit.const matches 5 run function overlimit:title/reward/disaster_5
execute if score #row overlimit.const matches 6 run function overlimit:title/reward/disaster_6
execute if score #row overlimit.const matches 7 run function overlimit:title/reward/disaster_7
execute if score #row overlimit.const matches 8 run function overlimit:title/reward/disaster_8
execute if score #row overlimit.const matches 9 run function overlimit:title/reward/disaster_9
execute if score #row overlimit.const matches 10 run function overlimit:title/reward/disaster_10
scoreboard players operation #title_goal overlimit.const = @s overlimit.tk.disa
scoreboard players operation #title_goal overlimit.const /= #50 overlimit.const
execute if score #title_goal overlimit.const > @s overlimit.tp.disa run function overlimit:title/pay_disaster
