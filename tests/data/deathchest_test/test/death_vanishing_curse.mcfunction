#> 消滅の呪い付きアイテムは死亡時にチェストへ格納されず消滅すること
# @dummy
# @padding 8
# @timeout 150

gamemode survival @s
clear @s
item replace entity @s hotbar.0 with minecraft:diamond_sword[minecraft:enchantments={"minecraft:vanishing_curse":1}] 1
item replace entity @s hotbar.1 with minecraft:apple 4

await delay 61t
kill @s
await delay 2t

assert entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5]
assert data entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5,limit=1] Items[{Slot:1b,id:"minecraft:apple",count:4}]
assert not data entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5,limit=1] Items[{id:"minecraft:diamond_sword"}]

data remove entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5,limit=1] Items
kill @e[type=minecraft:chest_minecart,tag=DeathChest,distance=..5]
succeed
