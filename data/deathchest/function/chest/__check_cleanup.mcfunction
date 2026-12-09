#> deathchest:chest/__check_cleanup

execute unless data entity @s Items[] run return run kill @s
execute if score @s DC.expire <= #now DC.now run kill @s
