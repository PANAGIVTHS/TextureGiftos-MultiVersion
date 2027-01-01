# Roots below your feet. They need half a second
tag @s add mobs.locked
playsound minecraft:block.rooted_dirt.break hostile @a ~ ~ ~ 1.2 0.6
execute at @p[gamemode=!creative,gamemode=!spectator,distance=..16] run function mobs:wild/root_here {kind:"snare",wait:12}
