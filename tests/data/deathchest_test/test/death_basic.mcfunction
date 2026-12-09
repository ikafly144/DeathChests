#> 死亡時にChest1/Chest2へアイテムが正しく格納され、CustomNameが付与されること
# @dummy
# @padding 8
# @timeout 200

gamemode survival @s
clear @s
item replace entity @s hotbar.0 with minecraft:diamond 3
item replace entity @s inventory.0 with minecraft:emerald 2
item replace entity @s inventory.18 with minecraft:iron_ingot 5

log ["[DIAG pre-kill] health=",{"nbt":"Health","entity":"@s"}," invuln=",{"nbt":"Invulnerable","entity":"@s"}," gm=",{"nbt":"playerGameType","entity":"@s"}]
execute store result score #kill_res DC.pos.y run kill @s
log ["[DIAG post-kill t0] res=",{"score":{"name":"#kill_res","objective":"DC.pos.y"}}," health=",{"nbt":"Health","entity":"@s"}," deathTime=",{"nbt":"DeathTime","entity":"@s"}]
execute store result score #dmg_res DC.pos.y run damage @s 100 minecraft:out_of_world
log ["[DIAG post-dmg-oow t0] res=",{"score":{"name":"#dmg_res","objective":"DC.pos.y"}}," health=",{"nbt":"Health","entity":"@s"}]
await delay 2t
log ["[DIAG t2] health=",{"nbt":"Health","entity":"@s"}," carts=",{"selector":"@e[type=minecraft:chest_minecart]"}]

assert entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5]
assert entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest2,distance=..5]
assert data entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5,limit=1] Items[{Slot:0b,id:"minecraft:diamond",count:3}]
assert data entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5,limit=1] Items[{Slot:9b,id:"minecraft:emerald",count:2}]
assert data entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest2,distance=..5,limit=1] Items[{Slot:0b,id:"minecraft:iron_ingot",count:5}]
assert data entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5,limit=1] CustomName
assert data entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest2,distance=..5,limit=1] CustomName
assert not data entity @s Inventory[0]

data remove entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest1,distance=..5,limit=1] Items
data remove entity @e[type=minecraft:chest_minecart,tag=DeathChest.Chest2,distance=..5,limit=1] Items
kill @e[type=minecraft:chest_minecart,tag=DeathChest,distance=..5]
succeed
