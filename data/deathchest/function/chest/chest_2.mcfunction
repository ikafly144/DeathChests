#> deathchest:chest/chest_2

function deathchest:chest/__init_entity
tag @s add DeathChest.Chest2
tag @s add DeathChest.Base
tag @n[type=minecraft:chest_minecart,tag=DeathChest.Chest1,tag=DeathChest.Temp] remove DeathChest.Base
data modify entity @s Items set from storage deathchest:__copy__ chest_2
ride @n[type=minecraft:chest_minecart,tag=DeathChest.Chest1,tag=DeathChest.Temp] mount @s
