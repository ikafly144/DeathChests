#> deathchest:chest/navi_player

tag @s add DeathChest.NaviTarget
execute as @e[type=minecraft:chest_minecart,tag=DeathChest.InTheEnd,distance=0..] unless data entity @s Passengers[0] if score @s DC.UUID1 = @a[tag=DeathChest.NaviTarget,limit=1] DC.UUID1 if score @s DC.UUID2 = @a[tag=DeathChest.NaviTarget,limit=1] DC.UUID2 if score @s DC.UUID3 = @a[tag=DeathChest.NaviTarget,limit=1] DC.UUID3 if score @s DC.UUID4 = @a[tag=DeathChest.NaviTarget,limit=1] DC.UUID4 positioned ~ ~1.8 ~ rotated as @a[tag=DeathChest.NaviTarget,limit=1] positioned ^ ^ ^2 facing entity @s feet run function deathchest:navi
tag @s remove DeathChest.NaviTarget
