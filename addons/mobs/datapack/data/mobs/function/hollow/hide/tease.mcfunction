# It is there. Its ear is on the ground, and it scratches. Or it stands at the bottom, and looks up
function mobs:hollow/nowhere
tag @s add mobs.teased
tag @s remove mobs.teases
execute if entity @e[type=marker,tag=mobs.spot,distance=..3] run function mobs:hollow/to_the_spot
kill @e[type=marker,tag=mobs.spot]
scoreboard players set #hide mobs.x 0
execute as @p[gamemode=!creative,gamemode=!spectator,distance=..64] at @s run function mobs:hollow/hide/how
execute if score #hide mobs.x matches 2 run function mobs:hollow/anim/scratch/play
execute unless score #hide mobs.x matches 2 run function mobs:hollow/anim/gaze_up/play
