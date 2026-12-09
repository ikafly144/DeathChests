#> deathchest:chest/uuid_copy

data remove storage deathchest:__uuid__ UUID
data modify storage deathchest:__uuid__ UUID set from entity @s UUID
execute store result score @s DC.UUID1 run data get storage deathchest:__uuid__ UUID[0]
execute store result score @s DC.UUID2 run data get storage deathchest:__uuid__ UUID[1]
execute store result score @s DC.UUID3 run data get storage deathchest:__uuid__ UUID[2]
execute store result score @s DC.UUID4 run data get storage deathchest:__uuid__ UUID[3]
