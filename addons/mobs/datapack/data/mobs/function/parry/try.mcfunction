# As whoever a blow is about to hit, at it. The attacker has the tag mobs.attacker.
# Only a shield that went up in the last 9 ticks parries, and only from the front. A sword glints 10 ticks before it lands
execute store result score #t mobs.x run time query gametime
scoreboard players operation #gap mobs.x = #t mobs.x
scoreboard players operation #gap mobs.x -= @s mobs.held
execute unless score #gap mobs.x matches 0..1 run return 0
scoreboard players operation #gap mobs.x = #t mobs.x
scoreboard players operation #gap mobs.x -= @s mobs.raised
execute unless score #gap mobs.x matches 0..9 run return 0
execute rotated as @s rotated ~ 0 positioned ^ ^ ^-50 unless entity @e[type=mannequin,tag=mobs.attacker,distance=50..] run return 0
tag @s remove mobs.struck
playsound minecraft:item.shield.block player @a ~ ~ ~ 1.2 1.3
playsound minecraft:block.anvil.land player @a ~ ~ ~ 0.5 1.9
execute anchored eyes positioned ^ ^-0.3 ^0.9 run particle minecraft:electric_spark ~ ~ ~ 0.15 0.15 0.15 0.6 25
execute anchored eyes positioned ^ ^-0.3 ^0.9 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0.5 20
tag @e[type=mannequin,tag=mobs.attacker] add mobs.parried
return 1
