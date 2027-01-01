tag @s add mobs.frozen
tag @s add mobs.locked
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..3] if score @s phantom.id = #new mobs.id run function mobs:hollow/stop
execute if predicate {condition:"random_chance",type:"random_chance",chance:0.5} run playsound minecraft:entity.creaking.freeze hostile @a[distance=..20] ~ ~ ~ 1 0.5
