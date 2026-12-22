# 候補XZの、プレイヤーと同じ高さを先に、段差は ±2 まで。
execute if function overlimit:city_clamp/spawn_boss_floor run return 1
execute positioned ~ ~1 ~ if function overlimit:city_clamp/spawn_boss_floor run return 1
execute positioned ~ ~-1 ~ if function overlimit:city_clamp/spawn_boss_floor run return 1
execute positioned ~ ~2 ~ if function overlimit:city_clamp/spawn_boss_floor run return 1
execute positioned ~ ~-2 ~ if function overlimit:city_clamp/spawn_boss_floor run return 1
return fail
