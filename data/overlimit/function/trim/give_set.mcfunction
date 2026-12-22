$item replace entity @s armor.head with minecraft:netherite_helmet[minecraft:trim={pattern:"minecraft:sentry",material:"minecraft:$(mat)"}]
$item replace entity @s armor.chest with minecraft:netherite_chestplate[minecraft:trim={pattern:"minecraft:sentry",material:"minecraft:$(mat)"}]
$item replace entity @s armor.legs with minecraft:netherite_leggings[minecraft:trim={pattern:"minecraft:sentry",material:"minecraft:$(mat)"}]
$item replace entity @s armor.feet with minecraft:netherite_boots[minecraft:trim={pattern:"minecraft:sentry",material:"minecraft:$(mat)"}]
function overlimit:trim/scan
$tellraw @s [{"translate": "overlimit.cmd.prefix","color":"gold"},{"translate":"overlimit.cmd.trim_give","color":"gray","with":[{"text":"$(mat)"}]}]
