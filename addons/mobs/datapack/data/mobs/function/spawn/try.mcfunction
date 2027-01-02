# As a player, at them: is there room for more, and where? By day there is less going on
execute if score #day mobs.time matches 1 if predicate {condition:"location_check",type:"location_check",predicate:{can_see_sky:true}} if predicate {condition:"random_chance",type:"random_chance",chance:0.5} run return 0
execute store result score #count mobs.x if entity @e[type=mannequin,tag=mobs.natural,distance=..96]
execute if score #count mobs.x >= #near mobs.spawns run return 0
execute store result score #count mobs.x if entity @e[type=mannequin,tag=mobs.natural]
execute if score #count mobs.x >= #all mobs.spawns run return 0
summon marker ~ ~ ~ {Tags:["mobs.place"]}
execute store result score #top mobs.x run data get entity @s Pos[1]
execute if predicate {condition:"location_check",type:"location_check",predicate:{can_see_sky:true}} run scoreboard players add #top mobs.x 12
# Under a roof or the ground: on the same floor
execute unless predicate {condition:"location_check",type:"location_check",predicate:{can_see_sky:true}} run scoreboard players add #top mobs.x 4
execute store result storage mobs: place.top int 1 run scoreboard players get #top mobs.x
function mobs:spawn/spread with storage mobs: place
execute as @e[type=marker,tag=mobs.place] at @s run function mobs:spawn/check
kill @e[type=marker,tag=mobs.place]
