# @s = プレイヤー。開始時は人ごとに最大6試行。失敗は予算を消費しない。
scoreboard players set #nr_burst overlimit.const 0
function overlimit:nether_raise/spawn_burst_loop
