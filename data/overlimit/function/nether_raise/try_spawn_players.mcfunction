# タグ overlimit.in_nether は tick が if dimension で付ける。述語は専用サーバーで外れる。
# サバイバル／アドベンチャー全員の周囲へ。誰もいなければ何もしない（予算は残す）。
execute as @a[tag=overlimit.in_nether,gamemode=!spectator,gamemode=!creative] at @s run function overlimit:nether_raise/try_spawn
