# 水平12〜24。方位スコアで1方向だけ、近い距離から進む。
# 真横は12〜24。斜めは9〜18（八角形距離でおよそ12〜24）。
scoreboard players set #nr_sok overlimit.const 0
execute if score #nr_dir overlimit.const matches 0 positioned ~12 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 0 positioned ~13 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 0 positioned ~14 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 0 positioned ~15 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 0 positioned ~16 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 0 positioned ~17 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 0 positioned ~18 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 0 positioned ~19 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 0 positioned ~20 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 0 positioned ~21 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 0 positioned ~22 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 0 positioned ~23 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 0 positioned ~24 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 1 positioned ~9 ~ ~9 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 1 positioned ~10 ~ ~10 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 1 positioned ~11 ~ ~11 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 1 positioned ~12 ~ ~12 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 1 positioned ~13 ~ ~13 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 1 positioned ~14 ~ ~14 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 1 positioned ~15 ~ ~15 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 1 positioned ~16 ~ ~16 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 1 positioned ~17 ~ ~17 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 1 positioned ~18 ~ ~18 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 2 positioned ~ ~ ~12 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 2 positioned ~ ~ ~13 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 2 positioned ~ ~ ~14 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 2 positioned ~ ~ ~15 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 2 positioned ~ ~ ~16 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 2 positioned ~ ~ ~17 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 2 positioned ~ ~ ~18 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 2 positioned ~ ~ ~19 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 2 positioned ~ ~ ~20 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 2 positioned ~ ~ ~21 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 2 positioned ~ ~ ~22 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 2 positioned ~ ~ ~23 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 2 positioned ~ ~ ~24 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 3 positioned ~-9 ~ ~9 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 3 positioned ~-10 ~ ~10 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 3 positioned ~-11 ~ ~11 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 3 positioned ~-12 ~ ~12 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 3 positioned ~-13 ~ ~13 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 3 positioned ~-14 ~ ~14 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 3 positioned ~-15 ~ ~15 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 3 positioned ~-16 ~ ~16 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 3 positioned ~-17 ~ ~17 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 3 positioned ~-18 ~ ~18 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 4 positioned ~-12 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 4 positioned ~-13 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 4 positioned ~-14 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 4 positioned ~-15 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 4 positioned ~-16 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 4 positioned ~-17 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 4 positioned ~-18 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 4 positioned ~-19 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 4 positioned ~-20 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 4 positioned ~-21 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 4 positioned ~-22 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 4 positioned ~-23 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 4 positioned ~-24 ~ ~ store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 5 positioned ~-9 ~ ~-9 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 5 positioned ~-10 ~ ~-10 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 5 positioned ~-11 ~ ~-11 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 5 positioned ~-12 ~ ~-12 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 5 positioned ~-13 ~ ~-13 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 5 positioned ~-14 ~ ~-14 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 5 positioned ~-15 ~ ~-15 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 5 positioned ~-16 ~ ~-16 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 5 positioned ~-17 ~ ~-17 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 5 positioned ~-18 ~ ~-18 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 6 positioned ~ ~ ~-12 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 6 positioned ~ ~ ~-13 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 6 positioned ~ ~ ~-14 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 6 positioned ~ ~ ~-15 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 6 positioned ~ ~ ~-16 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 6 positioned ~ ~ ~-17 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 6 positioned ~ ~ ~-18 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 6 positioned ~ ~ ~-19 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 6 positioned ~ ~ ~-20 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 6 positioned ~ ~ ~-21 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 6 positioned ~ ~ ~-22 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 6 positioned ~ ~ ~-23 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 6 positioned ~ ~ ~-24 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 7 positioned ~9 ~ ~-9 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 7 positioned ~10 ~ ~-10 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 7 positioned ~11 ~ ~-11 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 7 positioned ~12 ~ ~-12 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 7 positioned ~13 ~ ~-13 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 7 positioned ~14 ~ ~-14 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 7 positioned ~15 ~ ~-15 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 7 positioned ~16 ~ ~-16 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 7 positioned ~17 ~ ~-17 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
execute if score #nr_dir overlimit.const matches 7 positioned ~18 ~ ~-18 store success score #nr_sok overlimit.const run function overlimit:nether_raise/spawn_here
execute if score #nr_sok overlimit.const matches 1 run return 1
return fail
