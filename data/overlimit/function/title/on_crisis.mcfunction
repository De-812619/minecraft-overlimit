# scripts/gen_title_loot.py
advancement revoke @s only overlimit:title/hook_crisis
advancement grant @s only overlimit:title/root kill
scoreboard players add @s overlimit.tk.cris 1
scoreboard players add @s overlimit.tp.cris 0
scoreboard players operation #title_goal overlimit.const = @s overlimit.tk.cris
scoreboard players operation #title_goal overlimit.const /= #100 overlimit.const
execute if score #title_goal overlimit.const > @s overlimit.tp.cris run function overlimit:title/pay_crisis
