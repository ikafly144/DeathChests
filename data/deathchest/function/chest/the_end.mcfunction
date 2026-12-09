#> deathchest:chest/the_end

tag @s add DeathChest.InTheEnd
execute if entity @s[tag=DeathChest.Base] positioned over motion_blocking run tp @s ~ ~ ~
