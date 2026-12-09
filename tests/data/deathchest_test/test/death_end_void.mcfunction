#> エンドの奈落(y<=0)で死亡した場合、チェストにInTheEndタグとUUIDが設定され、プレイヤー側にもUUIDが格納されてy>=0へ浮遊すること
# @dimension minecraft:the_end
# @dummy
# @padding 8
# @timeout 150

gamemode survival @s
clear @s
item replace entity @s hotbar.0 with minecraft:diamond 1

await delay 61t
tp @s ~ -5 ~
kill @s
await delay 2t

assert score @s DC.UUID1 = @s DC.UUID1
assert score @s DC.UUID2 = @s DC.UUID2
assert score @s DC.UUID3 = @s DC.UUID3
assert score @s DC.UUID4 = @s DC.UUID4
assert entity @e[type=minecraft:chest_minecart,tag=DeathChest.InTheEnd]
assert score @e[type=minecraft:chest_minecart,tag=DeathChest.InTheEnd,limit=1,sort=nearest] DC.UUID1 = @s DC.UUID1
assert score @e[type=minecraft:chest_minecart,tag=DeathChest.InTheEnd,limit=1,sort=nearest] DC.UUID2 = @s DC.UUID2
assert score @e[type=minecraft:chest_minecart,tag=DeathChest.InTheEnd,limit=1,sort=nearest] DC.UUID3 = @s DC.UUID3
assert score @e[type=minecraft:chest_minecart,tag=DeathChest.InTheEnd,limit=1,sort=nearest] DC.UUID4 = @s DC.UUID4

data remove entity @e[type=minecraft:chest_minecart,tag=DeathChest.InTheEnd,limit=1,sort=nearest] Items
kill @e[type=minecraft:chest_minecart,tag=DeathChest.InTheEnd,limit=1,sort=nearest]
succeed
