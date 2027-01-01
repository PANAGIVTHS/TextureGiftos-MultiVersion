# As the body of a troll, at it
execute on passengers if entity @s[tag=mobs.lead] run scoreboard players operation @s mobs.seen = #now mobs.time
# From the moment a blow comes down it does not turn any more, so you can step aside
execute unless entity @s[tag=mobs.locked] rotated ~ 0 on passengers run function mobs:rig/turn
execute store result score #hurt mobs.hurt run data get entity @s HurtTime
execute if score #hurt mobs.hurt > @s mobs.hurt run function mobs:rig/red
execute if score #hurt mobs.hurt > @s mobs.hurt run playsound minecraft:entity.ravager.hurt hostile @a ~ ~ ~ 1 0.7
scoreboard players operation @s mobs.hurt = #hurt mobs.hurt
execute if score @s mobs.red matches 1.. run scoreboard players remove @s mobs.red 1
execute if score @s mobs.red matches 1 run function mobs:rig/not_red
scoreboard players operation #beat mobs.time = #now mobs.time
scoreboard players operation #beat mobs.time %= #20 mobs.time
execute if score #beat mobs.time matches 0 if predicate {condition:"random_chance",type:"random_chance",chance:0.1} run playsound minecraft:entity.ravager.ambient hostile @a ~ ~ ~ 1 0.6
scoreboard players operation #beat mobs.time = #now mobs.time
scoreboard players set #4 mobs.time 4
scoreboard players operation #beat mobs.time %= #4 mobs.time
execute if score #beat mobs.time matches 0 run function mobs:rig/gait
execute unless entity @s[tag=mobs.busy] run function mobs:troll/anim/stand
function mobs:troll/anim/tick
