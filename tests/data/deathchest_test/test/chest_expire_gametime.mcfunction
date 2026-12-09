#> DC.expireを超過した状態でインベントリが変化するとチェストが消滅しアイテムがドロップすること
# @dummy
# @padding 8
# @timeout 150

gamemode survival @s
clear @s
item replace entity @s hotbar.0 with minecraft:diamond 1

await delay 61t
kill @s
await delay 2t

assert entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5]
scoreboard players set @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5,limit=1] DC.expire 0
give @s minecraft:apple 1

await not entity @e[type=minecraft:chest_minecart,tag=DeathChest,distance=..5]
assert entity @e[type=minecraft:item,distance=..5,nbt={Item:{id:"minecraft:diamond",count:1}}]
kill @e[type=minecraft:item,distance=..5]
clear @s
succeed
