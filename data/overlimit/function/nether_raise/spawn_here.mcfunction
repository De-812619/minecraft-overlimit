# 候補XZの、プレイヤーと同じ高さを先に、上下5まで。下の部屋も許容する。岩盤天井までは見ない。
execute if function overlimit:nether_raise/spawn_column run return 1
execute positioned ~ ~1 ~ if function overlimit:nether_raise/spawn_column run return 1
execute positioned ~ ~-1 ~ if function overlimit:nether_raise/spawn_column run return 1
execute positioned ~ ~2 ~ if function overlimit:nether_raise/spawn_column run return 1
execute positioned ~ ~-2 ~ if function overlimit:nether_raise/spawn_column run return 1
execute positioned ~ ~3 ~ if function overlimit:nether_raise/spawn_column run return 1
execute positioned ~ ~-3 ~ if function overlimit:nether_raise/spawn_column run return 1
execute positioned ~ ~4 ~ if function overlimit:nether_raise/spawn_column run return 1
execute positioned ~ ~-4 ~ if function overlimit:nether_raise/spawn_column run return 1
execute positioned ~ ~5 ~ if function overlimit:nether_raise/spawn_column run return 1
execute positioned ~ ~-5 ~ if function overlimit:nether_raise/spawn_column run return 1
return fail
