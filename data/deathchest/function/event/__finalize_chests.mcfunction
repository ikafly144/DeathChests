#> deathchest:event/__finalize_chests

loot replace entity @s hotbar.0 loot deathchest:set_string
data modify storage deathchest:__inventory__ Inventory set from entity @s Inventory
execute as @e[type=minecraft:chest_minecart,tag=DeathChest.Temp] run data modify entity @s CustomName set from storage deathchest:__inventory__ Inventory[{Slot:0b}].components."minecraft:custom_name"
clear
data remove storage deathchest:__inventory__ Inventory

execute store result storage deathchest:__notify__ x int 1 run data get entity @n[type=minecraft:chest_minecart,tag=DeathChest.Temp,tag=DeathChest.Base] Pos[0]
execute store result storage deathchest:__notify__ y int 1 run data get entity @n[type=minecraft:chest_minecart,tag=DeathChest.Temp,tag=DeathChest.Base] Pos[1]
execute store result storage deathchest:__notify__ z int 1 run data get entity @n[type=minecraft:chest_minecart,tag=DeathChest.Temp,tag=DeathChest.Base] Pos[2]
data modify storage deathchest:__notify__ dimension set from entity @s Dimension
function deathchest:event/notify with storage deathchest:__notify__
data remove storage deathchest:__notify__ x
data remove storage deathchest:__notify__ y
data remove storage deathchest:__notify__ z
data remove storage deathchest:__notify__ dimension

schedule function deathchest:chest/__cleanup_loop 5t replace
