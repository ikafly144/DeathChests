#> deathchest:chest/__cleanup_loop

execute store result score #now DC.now run time query gametime
execute as @e[type=minecraft:chest_minecart,tag=DeathChest] run function deathchest:chest/__check_cleanup
execute if entity @e[type=minecraft:chest_minecart,tag=DeathChest] run schedule function deathchest:chest/__cleanup_loop 5t replace
