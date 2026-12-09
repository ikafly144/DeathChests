#> 死亡時にChest1/Chest2へアイテムが正しく格納され、CustomNameと座標通知が付与されること
# @dummy
# @padding 8
# @timeout 150

gamemode survival @s
clear @s
item replace entity @s hotbar.0 with minecraft:diamond 3
item replace entity @s inventory.0 with minecraft:emerald 2
item replace entity @s inventory.18 with minecraft:iron_ingot 5

await delay 61t
kill @s
await delay 2t

assert entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5]
assert entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest2,distance=..5]
assert data entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5,limit=1] Items[{Slot:0b,id:"minecraft:diamond",count:3}]
assert data entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5,limit=1] Items[{Slot:9b,id:"minecraft:emerald",count:2}]
assert data entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest2,distance=..5,limit=1] Items[{Slot:0b,id:"minecraft:iron_ingot",count:5}]
assert data entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5,limit=1] CustomName
assert data entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest2,distance=..5,limit=1] CustomName
assert not data entity @s Inventory[0]
assert chat "\\[DeathChest\\] Chest created at .* in minecraft:overworld" @s

data remove entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5,limit=1] Items
data remove entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest2,distance=..5,limit=1] Items
kill @e[type=minecraft:chest_minecart,tag=DeathChest,distance=..5]
succeed
