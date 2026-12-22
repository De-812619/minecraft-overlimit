execute unless score #cc_active overlimit.const matches 1 run return fail
title @a[tag=overlimit.in_end] times 10 70 20
title @a[tag=overlimit.in_end] title {"translate": "overlimit.event.city_clamp","color":"dark_red","bold":true}
title @a[tag=overlimit.in_end] subtitle {"translate": "overlimit.subtitle.clamp_fail","color":"red"}
tellraw @a[tag=overlimit.in_end] {"translate": "overlimit.msg.cc.fail","color":"red"}
function overlimit:stats/lose {holder:"#stat_cc_loss"}
function overlimit:city_clamp/end
function overlimit:pressure/add_1
