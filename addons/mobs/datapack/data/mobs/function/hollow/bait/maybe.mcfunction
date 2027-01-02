# Every second at night: somebody is in the forest, but not close to it. Then it may send for them
execute if entity @s[tag=mobs.by_day] run return 0
execute if score @s mobs.called matches 1.. run return 0
execute if score @s mobs.full matches 1.. run return 0
execute if entity @s[tag=mobs.at_bed] run return 0
execute if entity @s[tag=mobs.up] run return 0
execute if score #home mobs.x matches 2500.. run return 0
execute if entity @e[type=mannequin,tag=mobs.errand] run return 0
execute unless entity @a[gamemode=!creative,gamemode=!spectator,distance=22..72] run return 0
execute if entity @a[gamemode=!creative,gamemode=!spectator,distance=..22] run return 0
# Not out of a house
execute store result score #in mobs.x at @p[gamemode=!creative,gamemode=!spectator] run function mobs:hollow/roof
execute if score #in mobs.x matches 1 run return 0
execute unless predicate {condition:"random_chance",type:"random_chance",chance:$HOLLOW_SENDS} run return 0
tag @s add mobs.calls
tag @s add mobs.curious
