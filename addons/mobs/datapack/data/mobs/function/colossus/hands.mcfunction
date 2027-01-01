# The ground is full of them
execute store result score #hands mobs.x if entity @e[type=mannequin,tag=mobs.hand,distance=..40]
execute if score #hands mobs.x matches 3.. run return 0
execute at @p[gamemode=!creative,gamemode=!spectator,distance=..32] rotated ~ 0 positioned ^2 ^ ^-2 if block ~ ~1 ~ #mobs:open unless block ~ ~-0.5 ~ #mobs:open run function mobs:colossus/own_hand
execute at @p[gamemode=!creative,gamemode=!spectator,distance=..32] rotated ~ 0 positioned ^-2 ^ ^-2 if block ~ ~1 ~ #mobs:open unless block ~ ~-0.5 ~ #mobs:open run function mobs:colossus/own_hand
