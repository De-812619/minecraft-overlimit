# 開始方位はランダム。水平12から24へ、8方位を一周する。空振りは予算を使わない。
execute store result score #nr_dir overlimit.const run random value 0..7
scoreboard players set #nr_dleft overlimit.const 8
return run function overlimit:nether_raise/try_dirs
