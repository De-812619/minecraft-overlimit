# scripts/gen_title_loot.py
advancement revoke @s only overlimit:title/hook_disaster
advancement grant @s only overlimit:title/root kill
scoreboard players add @s overlimit.tk.disa 1
scoreboard players add @s overlimit.tp.disa 0
scoreboard players operation #title_goal overlimit.const = @s overlimit.tk.disa
scoreboard players operation #title_goal overlimit.const /= #50 overlimit.const
execute if score #title_goal overlimit.const > @s overlimit.tp.disa run function overlimit:title/pay_disaster
