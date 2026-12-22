# 開始方位はランダム。近い床から順に、8方位を一周する。空振りは予算を使わない。
execute store result score #cc_dir overlimit.const run random value 0..7
scoreboard players set #cc_dleft overlimit.const 8
return run function overlimit:city_clamp/try_dirs
