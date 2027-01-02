# Who sees it, where it stands or walks?
execute if score @s mobs.low matches 0 positioned ~ ~3.2 ~ as @a[distance=..64,gamemode=!spectator] run function mobs:hollow/eyes
execute if score #eye mobs.x matches ..1 if score @s mobs.low matches 0 positioned ~ ~1.7 ~ as @a[distance=..64,gamemode=!spectator] run function mobs:hollow/eyes
execute if score #eye mobs.x matches ..1 if score @s mobs.low matches 1.. positioned ~ ~0.8 ~ as @a[distance=..64,gamemode=!spectator] run function mobs:hollow/eyes
