execute store result score #most mobs.x run attribute @s max_health get 0.85
execute store result score #has mobs.x run data get entity @s Health
execute if score #has mobs.x < #most mobs.x run scoreboard players add #need mobs.x 1
