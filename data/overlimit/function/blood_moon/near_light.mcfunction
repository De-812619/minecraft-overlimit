execute if score #bm_light_n overlimit.const >= #bm_light_max overlimit.const run return 1
scoreboard players add #bm_light_n overlimit.const 1
execute align xyz positioned ~0.5 ~0.5 ~0.5 run return run overlimit near_light
