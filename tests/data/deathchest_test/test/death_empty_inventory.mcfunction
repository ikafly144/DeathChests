#> インベントリが空の状態で死亡した場合はデスチェストが召喚されないこと
# @dummy
# @padding 8
# @timeout 150

gamemode survival @s
clear @s

await delay 61t
kill @s
await delay 2t

assert not entity @e[type=minecraft:chest_minecart,tag=DeathChest,distance=..5]
succeed
