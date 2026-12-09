#> エンドの奈落(y<=0)で死亡した場合、チェストにInTheEndタグとUUIDが設定され、プレイヤー側にもUUIDが格納されてy>=0へ浮遊すること
# @dummy
# @padding 8
# @timeout 150

gamemode survival @s
clear @s
item replace entity @s hotbar.0 with minecraft:diamond 1

execute in minecraft:the_end run forceload add 0 0
execute in minecraft:the_end run setblock 0 64 0 minecraft:obsidian
execute in minecraft:the_end run tp @s 0.5 65 0.5
await delay 65t

execute in minecraft:the_end run tp @s 0.5 -5 0.5
execute in minecraft:the_end at @s run kill @s
await delay 2t

assert score @s DC.UUID1 = @s DC.UUID1
assert score @s DC.UUID2 = @s DC.UUID2
assert score @s DC.UUID3 = @s DC.UUID3
assert score @s DC.UUID4 = @s DC.UUID4
execute in minecraft:the_end positioned 0 0 0 run assert entity @e[type=minecraft:chest_minecart,tag=DeathChest.InTheEnd]
execute in minecraft:the_end positioned 0 0 0 run assert score @e[type=minecraft:chest_minecart,tag=DeathChest.InTheEnd,limit=1,sort=nearest] DC.UUID1 = @s DC.UUID1
execute in minecraft:the_end positioned 0 0 0 run assert score @e[type=minecraft:chest_minecart,tag=DeathChest.InTheEnd,limit=1,sort=nearest] DC.UUID2 = @s DC.UUID2
execute in minecraft:the_end positioned 0 0 0 run assert score @e[type=minecraft:chest_minecart,tag=DeathChest.InTheEnd,limit=1,sort=nearest] DC.UUID3 = @s DC.UUID3
execute in minecraft:the_end positioned 0 0 0 run assert score @e[type=minecraft:chest_minecart,tag=DeathChest.InTheEnd,limit=1,sort=nearest] DC.UUID4 = @s DC.UUID4

execute in minecraft:the_end positioned 0 0 0 run data remove entity @e[type=minecraft:chest_minecart,tag=DeathChest.InTheEnd,limit=1,sort=nearest] Items
execute in minecraft:the_end positioned 0 0 0 run kill @e[type=minecraft:chest_minecart,tag=DeathChest.InTheEnd,limit=1,sort=nearest]
execute in minecraft:the_end run setblock 0 64 0 minecraft:air
execute in minecraft:the_end run forceload remove 0 0
succeed
