#> インベントリ変化が起きなくても空になったチェストから順に自動消滅すること
# @dummy
# @padding 8
# @timeout 150

gamemode survival @s
clear @s
item replace entity @s hotbar.0 with minecraft:stone 1
item replace entity @s armor.head with minecraft:iron_helmet 1

await delay 61t
kill @s
await delay 2t

assert entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5]
assert entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest2,distance=..5]

# Chest1 のみ空にすると、インベントリ変化なしでも Chest1 だけ消滅し Chest2 は残る
data remove entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5,limit=1] Items
await not entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5]
assert entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest2,distance=..5]

# Chest2 も空にすると Chest2 も消滅する
data remove entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest2,distance=..5,limit=1] Items
await not entity @e[type=minecraft:chest_minecart,tag=DeathChest,distance=..5]

clear @s
succeed
