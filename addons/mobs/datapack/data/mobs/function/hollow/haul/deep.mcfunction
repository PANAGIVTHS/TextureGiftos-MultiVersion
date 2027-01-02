# #deep: how far below it is what it heard last
execute store result score #deep mobs.x run data get entity @n[type=marker,tag=mobs.hole] Pos[1]
execute store result score #top mobs.x run data get entity @n[type=marker,tag=mobs.heard] Pos[1]
scoreboard players operation #deep mobs.x -= #top mobs.x
