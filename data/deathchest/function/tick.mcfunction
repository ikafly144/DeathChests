execute as @e[type=minecraft:chest_minecart,tag=DeathChest] unless data entity @s Items[] run kill @s
kill @e[type=minecraft:chest_minecart,tag=DeathChest,nbt={PortalCooldown:0}]
execute as @e[type=minecraft:chest_minecart,tag=DeathChest.InTheEnd] unless data entity @s Passengers[0] at @s run particle minecraft:end_rod ~ ~ ~ 0 16 0 0 16 force @a
execute in minecraft:the_end as @a[distance=0..] at @s run function deathchest:chest/navi_player
