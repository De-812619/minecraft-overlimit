execute unless score #nr_active overlimit.const matches 1 run return fail
tellraw @a[tag=overlimit.in_nether] {"translate": "overlimit.msg.nr.cancel","color":"gray"}
function overlimit:nether_raise/end
