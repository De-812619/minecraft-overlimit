# 同じ高さの近い床を先に見る。方位スコアで1方向だけ進む。
scoreboard players set #cc_sok overlimit.const 0
execute if score #cc_dir overlimit.const matches 0 positioned ~2 ~ ~ store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 0 positioned ~3 ~ ~ store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 0 positioned ~4 ~ ~ store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 0 positioned ~5 ~ ~ store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 0 positioned ~6 ~ ~ store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 0 positioned ~7 ~ ~ store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 0 positioned ~8 ~ ~ store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 0 positioned ~9 ~ ~ store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 0 positioned ~10 ~ ~ store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 1 positioned ~2 ~ ~2 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 1 positioned ~3 ~ ~3 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 1 positioned ~4 ~ ~4 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 1 positioned ~5 ~ ~5 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 1 positioned ~6 ~ ~6 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 1 positioned ~7 ~ ~7 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 2 positioned ~ ~ ~2 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 2 positioned ~ ~ ~3 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 2 positioned ~ ~ ~4 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 2 positioned ~ ~ ~5 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 2 positioned ~ ~ ~6 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 2 positioned ~ ~ ~7 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 2 positioned ~ ~ ~8 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 2 positioned ~ ~ ~9 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 2 positioned ~ ~ ~10 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 3 positioned ~-2 ~ ~2 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 3 positioned ~-3 ~ ~3 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 3 positioned ~-4 ~ ~4 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 3 positioned ~-5 ~ ~5 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 3 positioned ~-6 ~ ~6 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 3 positioned ~-7 ~ ~7 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 4 positioned ~-2 ~ ~ store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 4 positioned ~-3 ~ ~ store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 4 positioned ~-4 ~ ~ store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 4 positioned ~-5 ~ ~ store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 4 positioned ~-6 ~ ~ store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 4 positioned ~-7 ~ ~ store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 4 positioned ~-8 ~ ~ store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 4 positioned ~-9 ~ ~ store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 4 positioned ~-10 ~ ~ store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 5 positioned ~-2 ~ ~-2 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 5 positioned ~-3 ~ ~-3 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 5 positioned ~-4 ~ ~-4 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 5 positioned ~-5 ~ ~-5 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 5 positioned ~-6 ~ ~-6 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 5 positioned ~-7 ~ ~-7 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 6 positioned ~ ~ ~-2 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 6 positioned ~ ~ ~-3 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 6 positioned ~ ~ ~-4 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 6 positioned ~ ~ ~-5 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 6 positioned ~ ~ ~-6 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 6 positioned ~ ~ ~-7 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 6 positioned ~ ~ ~-8 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 6 positioned ~ ~ ~-9 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 6 positioned ~ ~ ~-10 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 7 positioned ~2 ~ ~-2 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 7 positioned ~3 ~ ~-3 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 7 positioned ~4 ~ ~-4 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 7 positioned ~5 ~ ~-5 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 7 positioned ~6 ~ ~-6 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
execute if score #cc_dir overlimit.const matches 7 positioned ~7 ~ ~-7 store success score #cc_sok overlimit.const run function overlimit:city_clamp/spawn_boss_column
execute if score #cc_sok overlimit.const matches 1 run return 1
return fail
