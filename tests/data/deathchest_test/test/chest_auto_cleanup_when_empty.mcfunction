#> チェストの中身が空になるとtick処理で自動的に消滅すること
# @dummy
# @padding 8
# @timeout 150

gamemode survival @s
clear @s
item replace entity @s hotbar.0 with minecraft:stone 1

await delay 61t
kill @s
await delay 2t

assert entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5]
data remove entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5,limit=1] Items

await not entity @e[type=minecraft:chest_minecart,tag=DeathChest,distance=..5]
succeed
