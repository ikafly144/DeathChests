#> クリエイティブモードで死亡した場合はデスチェストが召喚されないこと
# @dummy
# @padding 8
# @timeout 150

gamemode creative @s
clear @s
item replace entity @s hotbar.0 with minecraft:diamond 1

await delay 61t
kill @s
await delay 2t

assert not entity @e[type=minecraft:chest_minecart,tag=DeathChest,distance=..5]
succeed
