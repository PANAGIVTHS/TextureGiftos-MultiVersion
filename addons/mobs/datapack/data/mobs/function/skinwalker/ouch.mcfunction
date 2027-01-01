# It was hit. In a skin it sounds like a player, and plays along twice
execute if entity @s[tag=!mobs.disguised] run playsound minecraft:entity.player.hurt hostile @a ~ ~ ~ 1 0.5
execute if entity @s[tag=!mobs.disguised] run return run playsound minecraft:entity.zombie_villager.hurt hostile @a ~ ~ ~ 1 0.6
playsound minecraft:entity.player.hurt player @a ~ ~ ~ 1 1
# A zombie does not count
execute if entity @e[type=#mobs:skinwalker_fights,distance=..4] run return 0
scoreboard players add @s mobs.glance 1
execute if score @s mobs.glance matches 3.. run scoreboard players set @s mobs.rest 1
execute store result score #hp mobs.x run data get entity @s Health
execute if score #hp mobs.x matches ..20 run scoreboard players set @s mobs.rest 1
