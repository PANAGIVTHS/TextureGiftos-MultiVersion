# How many trees this player has cut
scoreboard players set #cut mobs.x 0
scoreboard players operation #cut mobs.x += @s mobs.log_oak_log
scoreboard players operation #cut mobs.x += @s mobs.log_spruce_log
scoreboard players operation #cut mobs.x += @s mobs.log_birch_log
scoreboard players operation #cut mobs.x += @s mobs.log_jungle_log
scoreboard players operation #cut mobs.x += @s mobs.log_acacia_log
scoreboard players operation #cut mobs.x += @s mobs.log_dark_oak_log
scoreboard players operation #cut mobs.x += @s mobs.log_cherry_log
scoreboard players operation #cut mobs.x += @s mobs.log_mangrove_log
scoreboard players operation #cut mobs.x += @s mobs.log_pale_oak_log
execute if score #cut mobs.x > @s mobs.felled if entity @e[type=mannequin,tag=mobs.antlered,distance=..40] run function mobs:antlered/offended
scoreboard players operation @s mobs.felled = #cut mobs.x
