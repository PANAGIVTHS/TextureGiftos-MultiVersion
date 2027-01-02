execute store result score #life mobs.x run data get entity @s Health 100
execute if score #life mobs.x < @s mobs.life run function mobs:hollow/in_wall
scoreboard players operation @s mobs.life = #life mobs.x
execute if score #hurt mobs.hurt matches 9.. run tag @s add mobs.angry
function mobs:hollow/head
# It never opens a door. What walks for it believes that it already has one open
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..3] if score @s phantom.id = #new mobs.id run scoreboard players set @s phantom.door 1
# No fall is too deep for it
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..5] if score @s phantom.id = #new mobs.id run scoreboard players set @s phantom.fall 0
execute if entity @s[tag=mobs.climbing] run return run function mobs:hollow/climb/tick
# A door in its way gets broken, also when it does not hunt
execute unless entity @s[tag=mobs.angry] unless entity @s[tag=mobs.stalking] unless entity @s[tag=mobs.busy] unless entity @s[tag=mobs.bashing] if score @s mobs.gait matches 1.. run function mobs:hollow/door
execute if score @s mobs.dark matches 1.. run function mobs:hollow/in_the_dark
execute if score #beat20 mobs.time matches 0 run function mobs:hollow/each_second
execute if entity @s[tag=mobs.stalking,tag=!mobs.angry,tag=!mobs.at_bed,tag=!mobs.unseen] run function mobs:hollow/stalk
execute if entity @s[tag=mobs.angry] run function mobs:hollow/hunt
execute if entity @s[tag=mobs.held] run function mobs:hollow/hold
execute if entity @s[tag=mobs.drags] run function mobs:hollow/kill/pull
# In a low room, what can be hit is low, too
execute if score @s mobs.low matches 1.. as @e[type=magma_cube,tag=mobs.box,distance=..6] if score @s mobs.id = #id mobs.id run tp @s ~ ~0.1 ~
