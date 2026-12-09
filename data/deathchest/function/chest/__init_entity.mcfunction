#> deathchest:chest/__init_entity

data modify entity @s Invulnerable set value 1b
data modify entity @s NoGravity set value 1b

tag @s add DeathChest
tag @s add DeathChest.Temp
team join DC.NoColision @s
execute store result score @s DC.expire run time query gametime
scoreboard players operation @s DC.expire += #36000 DC.expire
