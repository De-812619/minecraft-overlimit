$scoreboard players add @s $(kill) 0
$scoreboard players operation #k overlimit.const = @s $(kill)
scoreboard players operation #disp overlimit.const = #k overlimit.const
$scoreboard players operation #disp overlimit.const /= $(width) overlimit.const
execute if score #disp overlimit.const > #20 overlimit.const run scoreboard players operation #disp overlimit.const = #20 overlimit.const
$scoreboard players operation #gap overlimit.const = $(width) overlimit.const
scoreboard players operation #rem overlimit.const = #k overlimit.const
$scoreboard players operation #rem overlimit.const %= $(width) overlimit.const
scoreboard players operation #gap overlimit.const -= #rem overlimit.const
$tellraw @s [{"translate":"overlimit.cmd.prefix","color":"gold"},{"translate":"overlimit.title.query","color":"gray","with":[{"translate":"$(rank)","color":"$(color)"},{"score":{"name":"#disp","objective":"overlimit.const"}},{"score":{"name":"#gap","objective":"overlimit.const"}}]}]
