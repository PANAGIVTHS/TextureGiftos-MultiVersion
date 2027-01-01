# Afraid of light in your hand
tag @s remove mobs.scared
execute as @a[gamemode=!creative,gamemode=!spectator,distance=..8] if items entity @s weapon.* #mobs:lights run tag @e[type=mannequin,tag=mobs.spider,distance=..9] add mobs.scared
