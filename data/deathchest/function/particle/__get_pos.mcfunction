#> deathchest:particle/__get_pos

execute store result storage deathchest:__pos__ x int 10 run data get entity @s Pos[0]
execute store result storage deathchest:__pos__ y int 10 run data get entity @s Pos[1]
execute store result storage deathchest:__pos__ z int 10 run data get entity @s Pos[2]
kill @s
