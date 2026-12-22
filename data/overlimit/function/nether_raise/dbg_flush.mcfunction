# 直前1秒のコア付け替えと湧き結果をサーバーログへ。チャットには出さない。
scoreboard players set #nr_dbg_t overlimit.const 0
scoreboard players set #nr_dbg_pred overlimit.const 0
scoreboard players set #nr_dbg_tag overlimit.const 0
execute as @a[tag=overlimit.nr_core,limit=1] if predicate overlimit:in_nether run scoreboard players set #nr_dbg_pred overlimit.const 1
execute if entity @a[tag=overlimit.nr_core,tag=overlimit.in_nether,limit=1] run scoreboard players set #nr_dbg_tag overlimit.const 1
overlimit nr_trace
