execute if score @s mobs.rest matches 1.. run scoreboard players remove @s mobs.rest 1
execute if score #beat4 mobs.time matches 0 run particle minecraft:entity_effect{color:[0.4,0.9,0.3,1.0]} ~ ~0.9 ~ 0.3 0.3 0.3 1 1
execute if score #beat4 mobs.time matches 0 run effect clear @e[type=mannequin,tag=mobs.mob,distance=..24] poison
execute if score @s mobs.state matches 1.. run scoreboard players remove @s mobs.state 1
execute if score #beat20 mobs.time matches 0 run function mobs:doctor/look_after
# The engine runs as fast as a player when it presses keys, whatever its speed is. This one is a little faster
scoreboard players operation #new mobs.id = @s phantom.id
execute unless score #hurt mobs.hurt matches 1.. as @e[type=zombified_piglin,tag=phantom_driver,distance=..2] if score @s phantom.id = #new mobs.id if score @s phantom.thrust matches 1.. if entity @s[nbt={OnGround:1b}] run function mobs:doctor/hurry
