# As whoever it follows, at them. #hide: 1 = on a pillar, 2 = in the ground, 3 = out in the open, 0 = something else
execute store result score #y mobs.x run data get entity @s Pos[1]
execute as @n[type=mannequin,tag=mobs.hollow] store result score #mine mobs.x run data get entity @s Pos[1]
scoreboard players operation #mine mobs.x -= #y mobs.x
# A pillar: hardly anything beside it, one and two blocks down
scoreboard players set #sides mobs.x 0
execute if score #mine mobs.x matches ..-4 unless block ~ ~-1 ~ #mobs:open run function mobs:hollow/hide/sides
# Near the edge, or on a pillar of two blocks
execute if score #mine mobs.x matches ..-4 if score #sides mobs.x matches ..5 align xyz positioned ~0.5 ~ ~0.5 run function mobs:hollow/hide/narrow
execute if score #sides mobs.x matches 6.. run return run scoreboard players set #hide mobs.x 1
# In the ground: below where they went down, and with something around them or above them
execute store result score #went mobs.x run data get entity @n[type=marker,tag=mobs.went,distance=..28] Pos[1]
execute unless entity @e[type=marker,tag=mobs.went,distance=..28] run scoreboard players operation #went mobs.x = #y mobs.x
scoreboard players operation #went mobs.x -= #y mobs.x
scoreboard players set #shut mobs.x 0
execute if score #went mobs.x matches 2.. run function mobs:hollow/hide/shut
execute if score #shut mobs.x matches 1 run return run scoreboard players set #hide mobs.x 2
execute if score #went mobs.x matches ..1 if score #mine mobs.x matches -6..6 run scoreboard players set #hide mobs.x 3
