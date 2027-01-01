# One look, from their eyes to the first window or door
scoreboard players remove #ray mobs.x 1
execute if score #ray mobs.x matches ..0 run return 0
execute if block ~ ~ ~ #mobs:window run return run function mobs:hollow/outside {what:"by_window"}
execute if block ~ ~ ~ #minecraft:wooden_doors run return run function mobs:hollow/outside {what:"by_door"}
execute unless block ~ ~ ~ #phantom:see_through run return 0
execute positioned ^ ^ ^0.5 run function mobs:hollow/look_out
