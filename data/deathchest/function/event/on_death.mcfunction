advancement revoke @s only deathchest:death
execute unless entity @s[nbt={Health:0f}] run return 0
execute if entity @s[gamemode=creative] run return 0
execute if entity @s[gamemode=spectator] run return 0

clear @s *[minecraft:enchantments~[{enchantments:["vanishing_curse"], level:{min:1}}]]

function deathchest:chest/copy
execute if data storage deathchest:__copy__ chest_1[0] summon minecraft:chest_minecart run function deathchest:chest/new
execute unless data storage deathchest:__copy__ chest_1[0] if data storage deathchest:__copy__ chest_2[0] summon minecraft:chest_minecart run function deathchest:chest/chest_2

execute unless entity @s[nbt={XpLevel:0}] at @s run function deathchest:xp

# the_end にいる場合
execute store result score @s DC.pos.y run data get entity @s Pos[1]
execute if entity @s[nbt={Dimension:"minecraft:the_end"}] if score @s DC.pos.y matches ..0 if entity @e[type=minecraft:chest_minecart,tag=DeathChest.Temp] run function deathchest:chest/uuid_copy
execute if entity @s[nbt={Dimension:"minecraft:the_end"}] if score @s DC.pos.y matches ..0 as @e[type=minecraft:chest_minecart,tag=DeathChest.Temp] run function deathchest:chest/the_end

clear

execute if entity @e[type=minecraft:chest_minecart,tag=DeathChest.Temp] run loot replace entity @s hotbar.0 loot deathchest:set_string
execute if entity @e[type=minecraft:chest_minecart,tag=DeathChest.Temp] run data modify storage deathchest:__inventory__ Inventory set from entity @s Inventory
execute if entity @e[type=minecraft:chest_minecart,tag=DeathChest.Temp] as @e[type=minecraft:chest_minecart,tag=DeathChest.Temp] run data modify entity @s CustomName set from storage deathchest:__inventory__ Inventory[{Slot:0b}].components."minecraft:custom_name"
clear
data remove storage deathchest:__inventory__ Inventory

tag @e[type=minecraft:chest_minecart,tag=DeathChest.Temp] remove DeathChest.Temp
