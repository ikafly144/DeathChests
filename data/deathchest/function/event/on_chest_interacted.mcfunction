#> deathchest:event/on_chest_interacted

advancement revoke @s only deathchest:chest_interacted
execute if entity @e[type=minecraft:chest_minecart,tag=DeathChest] run schedule function deathchest:chest/__cleanup_loop 5t replace
