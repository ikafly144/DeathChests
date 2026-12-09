#> 死亡時にレベルに応じた経験値オーブ(level*7)が生成されプレイヤーの経験値がリセットされること
# @dummy
# @padding 8
# @timeout 150

gamemode survival @s
clear @s
xp set @s 10 levels
xp set @s 0 points

await delay 61t
kill @s
await delay 2t

assert entity @e[type=minecraft:experience_orb,distance=..5,nbt={Value:70s}]
assert data entity @s {XpLevel:0}

kill @e[type=minecraft:experience_orb,distance=..5]
succeed
