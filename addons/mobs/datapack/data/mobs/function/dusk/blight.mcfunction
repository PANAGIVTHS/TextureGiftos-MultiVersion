# Every hit leaves a mark for 6 seconds. The third one bursts
scoreboard players add @s mobs.blight 1
scoreboard players set @s mobs.marked 120
execute if score @s mobs.blight matches 3.. at @s run function mobs:dusk/blight_bursts
