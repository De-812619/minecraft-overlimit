scoreboard players set #title_fit overlimit.const 0
data modify storage overlimit:title slot set value "hotbar.0"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "hotbar.1"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "hotbar.2"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "hotbar.3"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "hotbar.4"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "hotbar.5"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "hotbar.6"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "hotbar.7"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "hotbar.8"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.0"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.1"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.2"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.3"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.4"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.5"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.6"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.7"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.8"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.9"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.10"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.11"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.12"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.13"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.14"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.15"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.16"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.17"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.18"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.19"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.20"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.21"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.22"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.23"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.24"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.25"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
data modify storage overlimit:title slot set value "inventory.26"
execute if score #title_fit overlimit.const matches 0 run function overlimit:title/slot_try with storage overlimit:title
execute if score #title_fit overlimit.const matches 0 at @s run function overlimit:title/spawn_ground with storage overlimit:title
execute if score #tier overlimit.const matches ..20 if score #title_fit overlimit.const matches 1 run function overlimit:title/chat_got with storage overlimit:title
execute if score #tier overlimit.const matches ..20 if score #title_fit overlimit.const matches 0 run function overlimit:title/chat_drop with storage overlimit:title
execute if score #tier overlimit.const matches 21.. if score #title_fit overlimit.const matches 1 run function overlimit:title/chat_again with storage overlimit:title
execute if score #tier overlimit.const matches 21.. if score #title_fit overlimit.const matches 0 run function overlimit:title/chat_again_drop with storage overlimit:title
