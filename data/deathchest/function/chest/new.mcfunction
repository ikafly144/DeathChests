#> deathchest:chest/new

function deathchest:chest/__init_entity
tag @s add DeathChest.Chest1
tag @s add DeathChest.Base
data modify entity @s Items set from storage deathchest:__copy__ chest_1
execute if data storage deathchest:__copy__ chest_2[-1] summon minecraft:chest_minecart run function deathchest:chest/chest_2
