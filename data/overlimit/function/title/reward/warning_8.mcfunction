# scripts/gen_title_loot.py
data modify storage overlimit:title id set value "overlimit:title/stack/quiet_8"
data modify storage overlimit:title rank set value "overlimit.title.rank.warning"
data modify storage overlimit:title color set value "gold"
data modify storage overlimit:title msg set value "overlimit.title.item.quiet"
function overlimit:title/deposit
