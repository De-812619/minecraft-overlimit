execute if score #bm_active overlimit.const matches 1 run return run function overlimit:suppress/force_bm
execute if score #no_active overlimit.const matches 1 run return run function overlimit:suppress/force_no
execute if score #no_nethering overlimit.const matches 1 run return run function overlimit:suppress/force_no
tellraw @s {"translate": "overlimit.cmd.no_event","color":"red"}
