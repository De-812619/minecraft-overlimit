execute unless score #nr_active overlimit.const matches 1 run return fail
title @a[tag=overlimit.in_nether] times 10 70 20
title @a[tag=overlimit.in_nether] title {"translate": "overlimit.event.nether_raise","color":"dark_red","bold":true}
title @a[tag=overlimit.in_nether] subtitle {"translate": "overlimit.subtitle.timeout","color":"red"}
tellraw @a[tag=overlimit.in_nether] {"translate": "overlimit.msg.nr.timeout","color":"red"}
function overlimit:stats/lose {holder:"#stat_nr_loss"}
execute unless score #nr_fail_boost overlimit.const matches 1 run scoreboard players set #nr_fail_boost overlimit.const 1
function overlimit:nether_raise/end
function overlimit:pressure/add_1
