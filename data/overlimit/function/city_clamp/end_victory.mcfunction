execute unless score #cc_active overlimit.const matches 1 run return fail
title @a[tag=overlimit.in_end] times 10 70 20
title @a[tag=overlimit.in_end] title {"translate": "overlimit.event.city_clamp","color":"gold","bold":true}
title @a[tag=overlimit.in_end] subtitle {"translate": "overlimit.subtitle.clamp_ok","color":"yellow"}
tellraw @a[tag=overlimit.in_end] {"translate": "overlimit.msg.cc.victory","color":"gold"}
function overlimit:stats/win {holder:"#stat_cc_wins",event:5}
execute as @a[tag=overlimit.in_end] run function overlimit:reward/give_xp
execute if score #cc_omen overlimit.const matches 1 as @a[tag=overlimit.in_end] run function overlimit:reward/give_xp
execute as @a[tag=overlimit.in_end] at @s run function overlimit:city_clamp/place_reward
function overlimit:city_clamp/end
function overlimit:heat/add
function overlimit:pressure/sub_2
