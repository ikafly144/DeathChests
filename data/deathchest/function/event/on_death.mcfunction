advancement revoke @s only deathchest:death
execute unless entity @s[nbt={Health:0f}] run return 0
execute if entity @s[gamemode=creative] run return 0
execute if entity @s[gamemode=spectator] run return 0

clear @s *[minecraft:enchantments~[{enchantments:["vanishing_curse"], level:{min:1}}]]

function deathchest:chest/copy
execute if data storage deathchest:__copy__ chest_1[0] summon minecraft:chest_minecart run function deathchest:chest/new
execute unless data storage deathchest:__copy__ chest_1[0] if data storage deathchest:__copy__ chest_2[0] summon minecraft:chest_minecart run function deathchest:chest/chest_2

execute unless entity @s[nbt={XpLevel:0}] at @s run function deathchest:xp

# the_end 奈落死亡時は安全な高さへ移動
execute store result score @s DC.pos.y run data get entity @s Pos[1]
execute if entity @s[nbt={Dimension:"minecraft:the_end"}] if score @s DC.pos.y matches ..0 as @e[type=minecraft:chest_minecart,tag=DeathChest.Temp] run function deathchest:chest/the_end

clear

execute if entity @e[type=minecraft:chest_minecart,tag=DeathChest.Temp] run function deathchest:event/__finalize_chests

data remove storage deathchest:__copy__ inventory
data remove storage deathchest:__copy__ equipment
data remove storage deathchest:__copy__ chest_1
data remove storage deathchest:__copy__ chest_2
tag @e[type=minecraft:chest_minecart,tag=DeathChest.Temp] remove DeathChest.Temp
