# Macro: {times}. As the body, when it starts to go through the opening with mobs.hole: how often did it use this one lately?
# That is kept at the opening itself, so it knows it again when somebody has put in a new door or window
scoreboard players set #used mobs.x 0
execute store result score #now mobs.when run time query gametime
execute at @n[type=marker,tag=mobs.hole] as @e[type=marker,tag=mobs.scar,distance=..1.6] run function mobs:hollow/tear/count
execute unless score #used mobs.x matches 1.. at @n[type=marker,tag=mobs.hole] run summon marker ~ ~ ~ {Tags:["mobs.scar","mobs.new_scar"]}
scoreboard players set @e[type=marker,tag=mobs.new_scar] mobs.used 1
scoreboard players operation @e[type=marker,tag=mobs.new_scar] mobs.when = #now mobs.when
tag @e[type=marker,tag=mobs.new_scar] remove mobs.new_scar
execute store result score #grief mobs.x run gamerule mob_griefing
execute unless score #grief mobs.x matches 1 run return fail
$execute unless score #used mobs.x matches $(times).. run return fail
# It needs to stand on the ground in front of it
execute rotated as @n[type=marker,tag=mobs.hole] at @n[type=marker,tag=mobs.hole] run function mobs:hollow/tear/ground
execute if score #ground mobs.x matches -1 run return fail
return 1
