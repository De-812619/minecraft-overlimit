# scripts/gen_title_loot.py
advancement revoke @s only overlimit:title/hook_danger
advancement grant @s only overlimit:title/root kill
scoreboard players add @s overlimit.tk.dang 1
scoreboard players add @s overlimit.tp.dang 0
scoreboard players operation #title_goal overlimit.const = @s overlimit.tk.dang
scoreboard players operation #title_goal overlimit.const /= #200 overlimit.const
execute if score #title_goal overlimit.const > @s overlimit.tp.dang run function overlimit:title/pay_danger
