# As the body of a knight, at it
execute if score @s phantom.guard matches 1 unless entity @s[tag=mobs.guarding] run function mobs:knight/shield_up
execute unless score @s phantom.guard matches 1 if entity @s[tag=mobs.guarding] run function mobs:knight/shield_down
execute store result score #hurt mobs.hurt run data get entity @s HurtTime
execute if score #hurt mobs.hurt > @s mobs.hurt run playsound minecraft:entity.iron_golem.hurt hostile @a ~ ~ ~ 0.8 1.3
execute if score #hurt mobs.hurt > @s mobs.hurt run playsound minecraft:entity.wither_skeleton.hurt hostile @a ~ ~ ~ 0.7 0.7
scoreboard players operation @s mobs.hurt = #hurt mobs.hurt
