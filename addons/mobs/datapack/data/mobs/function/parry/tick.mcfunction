# As a staggering mob, at it
scoreboard players remove @s mobs.stun 1
execute store result score #hp mobs.x run data get entity @s Health 10
scoreboard players operation #lost mobs.x = @s mobs.hp
scoreboard players operation #lost mobs.x -= #hp mobs.x
execute if score #lost mobs.x matches 1.. run function mobs:parry/opening
execute store result score @s mobs.hp run data get entity @s Health 10
execute if score #beat4 mobs.time matches 0 unless entity @s[tag=mobs.king] run particle minecraft:crit ~ ~2.3 ~ 0.3 0.05 0.3 0.05 4
execute if score #beat4 mobs.time matches 0 if entity @s[tag=mobs.king] run particle minecraft:crit ~ ~4.3 ~ 0.5 0.05 0.5 0.05 8
execute if score @s mobs.stun matches ..0 run tag @s remove mobs.stunned
