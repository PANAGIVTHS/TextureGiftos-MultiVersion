# As a player, at them: one Hollow for everybody who is here together, and only where there are forests
tag @a remove mobs.asks
tag @s add mobs.asks
execute store result score #px mobs.x run data get entity @s Pos[0]
execute store result score #pz mobs.x run data get entity @s Pos[2]
# Theirs lives near here, seen or not
scoreboard players set #has mobs.x 0
execute if score @s mobs.mine matches 1.. run function mobs:hollow/wild/has
execute if score #has mobs.x matches 1 run return 0
# Somebody of the group has one: it is after all of them
execute as @a[tag=!mobs.asks,distance=..192,scores={mobs.mine=1..}] if score #has mobs.x matches 0 run function mobs:hollow/wild/share
execute if score #has mobs.x matches 1 run return 0
# They killed one: there is peace for some days
execute if score @s mobs.peace > #now mobs.time run return 0
# One from an egg, or that of other people
execute if entity @e[type=mannequin,tag=mobs.hollow,distance=..300] run return 0
execute unless predicate {condition:"random_chance",type:"random_chance",chance:$HOLLOW_COMES} run return 0
scoreboard players set #tries mobs.x 12
function mobs:hollow/wild/look
