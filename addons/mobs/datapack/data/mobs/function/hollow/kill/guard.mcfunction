# Every second while it eats: whoever comes too close is next
execute unless entity @s[tag=mobs.drags] unless entity @a[gamemode=!creative,gamemode=!spectator,distance=..5] run return 0
execute if entity @s[tag=mobs.drags] unless entity @a[gamemode=!creative,gamemode=!spectator,distance=..3] run return 0
tag @s add mobs.angry
