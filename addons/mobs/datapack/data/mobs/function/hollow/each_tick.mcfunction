execute if score #hurt mobs.hurt matches 9.. run tag @s add mobs.angry
execute if entity @s[tag=mobs.stalking,tag=!mobs.angry] run function mobs:hollow/stalk
execute if entity @s[tag=mobs.angry] run function mobs:hollow/hunt
execute if entity @s[tag=mobs.held] run function mobs:hollow/hold
# In a low room, what can be hit is low, too
execute if score @s mobs.low matches 1.. as @e[type=magma_cube,tag=mobs.box,distance=..6] if score @s mobs.id = #id mobs.id run tp @s ~ ~0.1 ~
