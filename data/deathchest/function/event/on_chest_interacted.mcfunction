#> deathchest:event/on_chest_interacted

advancement revoke @s only deathchest:chest_interacted
schedule function deathchest:chest/__cleanup_loop 5t replace
