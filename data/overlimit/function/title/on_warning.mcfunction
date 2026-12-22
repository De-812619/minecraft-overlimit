# scripts/gen_title_loot.py
advancement revoke @s only overlimit:title/hook_warning
advancement grant @s only overlimit:title/root kill
scoreboard players add @s overlimit.tk.warn 1
scoreboard players add @s overlimit.tp.warn 0
scoreboard players operation #title_goal overlimit.const = @s overlimit.tk.warn
scoreboard players operation #title_goal overlimit.const /= #500 overlimit.const
execute if score #title_goal overlimit.const > @s overlimit.tp.warn run function overlimit:title/pay_warning
