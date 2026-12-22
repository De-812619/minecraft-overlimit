tag @s remove overlimit.nr_new
scoreboard players add #nr_alive overlimit.const 1
data merge entity @s {IsImmuneToZombification:1b,TimeInOverworld:0,CanPickUpLoot:0b}
execute if entity @s[type=minecraft:piglin] run item replace entity @s weapon.mainhand with minecraft:golden_sword
execute if entity @s[type=minecraft:piglin_brute] run item replace entity @s weapon.mainhand with minecraft:golden_axe
function overlimit:nether_raise/pick_rank
data merge entity @s {drop_chances:{head:0.0f,mainhand:0.0f}}
attribute @s minecraft:follow_range modifier add overlimit:nr_follow 24 add_value
tag @s add overlimit.scanned
function overlimit:nether_raise/anger
function overlimit:nether_raise/glow
scoreboard players add #nr_dbg_ok overlimit.const 1
overlimit nr_marked
