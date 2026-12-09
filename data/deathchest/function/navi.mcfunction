#> deathchest:navi

execute positioned 0.0 0.0 0.0 positioned ^ ^ ^32 summon minecraft:marker run function deathchest:particle/__get_pos
execute as @a[tag=DeathChest.NaviTarget,limit=1] run function deathchest:particle/__flame with storage deathchest:__pos__
