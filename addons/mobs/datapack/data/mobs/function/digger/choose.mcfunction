# As him, at him: is there room for a grave, two blocks of earth and one for the stone? Not where he would ruin something
execute store result score #grief mobs.x run gamerule mob_griefing
execute if score #grief mobs.x matches 0 run return 0
execute store result score #graves mobs.x if entity @e[type=marker,tag=mobs.tomb,distance=..40]
execute if score #graves mobs.x matches 5.. run return 0
execute if entity @e[type=marker,tag=mobs.tomb,distance=..5] run return 0
scoreboard players set #ok mobs.x 0
execute if score #ok mobs.x matches 0 align xyz positioned ~0.5 ~ ~0.5 rotated 0 0 run function mobs:digger/fits
execute if score #ok mobs.x matches 0 align xyz positioned ~0.5 ~ ~0.5 rotated 90 0 run function mobs:digger/fits
execute if score #ok mobs.x matches 0 align xyz positioned ~0.5 ~ ~0.5 rotated 180 0 run function mobs:digger/fits
execute if score #ok mobs.x matches 0 align xyz positioned ~0.5 ~ ~0.5 rotated -90 0 run function mobs:digger/fits
