# It brought them. Nobody needs it any more, and it goes where nobody sees it
tag @s remove mobs.errand
tag @s add mobs.dismissed
scoreboard players set @s mobs.wait 0
execute as @n[type=mannequin,tag=mobs.hollow,tag=mobs.baits,distance=..16] at @s if entity @a[gamemode=!creative,gamemode=!spectator,distance=..18] run tag @s add mobs.angry
