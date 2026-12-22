# scripts/gen_title_loot.py
data modify storage overlimit:title id set value "overlimit:title/gear/diamond_pickaxe_5"
data modify storage overlimit:title rank set value "overlimit.title.rank.danger"
data modify storage overlimit:title color set value "red"
data modify storage overlimit:title msg set value "overlimit.title.item.diamond_pickaxe"
function overlimit:title/deposit
