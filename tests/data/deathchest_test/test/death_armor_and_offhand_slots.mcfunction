#> 防具・オフハンドのみ所持して死亡した場合、空きスロットでSlot番号が上書きされずChest2のみ生成されること
# @dummy
# @padding 8
# @timeout 150

gamemode survival @s
clear @s
item replace entity @s armor.head with minecraft:diamond_helmet 1
item replace entity @s weapon.offhand with minecraft:shield 1

await delay 61t
kill @s
await delay 2t

assert not entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5]
assert entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest2,distance=..5]
assert data entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest2,distance=..5,limit=1] Items[{Slot:9b,id:"minecraft:diamond_helmet"}]
assert data entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest2,distance=..5,limit=1] Items[{Slot:13b,id:"minecraft:shield"}]
assert data entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest2,distance=..5,limit=1] CustomName

data remove entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest2,distance=..5,limit=1] Items
kill @e[type=minecraft:chest_minecart,tag=DeathChest,distance=..5]
succeed
