# scripts/gen_title_loot.py
data modify storage overlimit:title id set value "overlimit:title/roll/disaster_10"
data modify storage overlimit:title rank set value "overlimit.title.rank.disaster"
data modify storage overlimit:title color set value "blue"
data modify storage overlimit:title msg set value "overlimit.title.item.ul_or_gear"
function overlimit:title/deposit
