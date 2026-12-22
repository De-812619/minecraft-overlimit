tag @s remove overlimit.hg_new
scoreboard players set @s overlimit.hg_life 60
scoreboard players operation @s overlimit.hg_owner = @a[tag=overlimit.hg_caster,limit=1] overlimit.hg_owner
