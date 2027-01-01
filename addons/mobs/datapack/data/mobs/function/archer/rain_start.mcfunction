# Arrows straight up. A ring on the ground shows where they come down
function mobs:archer/lower
playsound minecraft:entity.arrow.shoot hostile @a ~ ~ ~ 1.4 0.6
particle minecraft:flame ~ ~3 ~ 0.1 1 0.1 0.02 20
execute at @e[tag=mobs.aim,limit=1,sort=nearest] run summon marker ~ ~ ~ {Tags:["mobs.rain","mobs.new_part"]}
tag @e[tag=mobs.aim] remove mobs.aim
data modify entity @e[type=marker,tag=mobs.new_part,tag=mobs.rain,limit=1] data.owner set from entity @s UUID
scoreboard players set @e[type=marker,tag=mobs.new_part,tag=mobs.rain] mobs.time 50
tag @e[type=marker,tag=mobs.rain] remove mobs.new_part
