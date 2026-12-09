#> エンドの奈落(y<=0)で死亡した場合、チェストにInTheEndタグが付与されて地面上に移動すること
# @padding 8
# @timeout 150

execute in minecraft:the_end run forceload add 0 0
execute in minecraft:the_end run setblock 0 64 0 minecraft:obsidian
execute in minecraft:the_end positioned 0.5 65 0.5 run dummy DummyEnd spawn

gamemode survival DummyEnd
clear DummyEnd
item replace entity DummyEnd hotbar.0 with minecraft:diamond 1

await delay 61t
execute in minecraft:the_end run tp DummyEnd 0.5 -5 0.5
execute in minecraft:the_end at DummyEnd run kill DummyEnd
await delay 2t

execute in minecraft:the_end positioned 0 65 0 run assert entity @e[type=minecraft:chest_minecart,tag=DeathChest.InTheEnd,dx=2,dy=3,dz=2]
execute in minecraft:the_end positioned 0 65 0 run assert data entity @e[type=minecraft:chest_minecart,tag=DeathChest.InTheEnd,limit=1,sort=nearest] CustomName

execute in minecraft:the_end positioned 0 65 0 run data remove entity @e[type=minecraft:chest_minecart,tag=DeathChest.InTheEnd,limit=1,sort=nearest] Items
execute in minecraft:the_end positioned 0 65 0 run kill @e[type=minecraft:chest_minecart,tag=DeathChest.InTheEnd,limit=1,sort=nearest]
dummy DummyEnd leave
execute in minecraft:the_end run setblock 0 64 0 minecraft:air
execute in minecraft:the_end run forceload remove 0 0
succeed
