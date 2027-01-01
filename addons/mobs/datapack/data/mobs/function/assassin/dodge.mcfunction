# A step through the smoke, to one side
particle minecraft:large_smoke ~ ~1 ~ 0.3 0.6 0.3 0.02 25
playsound minecraft:entity.enderman.teleport hostile @a ~ ~ ~ 0.5 1.8
tag @s add mobs.new_mob
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..3] if score @s phantom.id = #new mobs.id run tag @s add mobs.new_mob
scoreboard players set #moved mobs.x 0
execute if predicate {condition:"random_chance",type:"random_chance",chance:0.5} rotated ~ 0 positioned ^2.4 ^ ^-0.6 if block ~ ~ ~ #mobs:open if block ~ ~1 ~ #mobs:open unless block ~ ~-1 ~ #mobs:open store success score #moved mobs.x run tp @e[tag=mobs.new_mob] ~ ~ ~
execute if score #moved mobs.x matches 0 rotated ~ 0 positioned ^-2.4 ^ ^-0.6 if block ~ ~ ~ #mobs:open if block ~ ~1 ~ #mobs:open unless block ~ ~-1 ~ #mobs:open run tp @e[tag=mobs.new_mob] ~ ~ ~
tag @e[tag=mobs.new_mob] remove mobs.new_mob
