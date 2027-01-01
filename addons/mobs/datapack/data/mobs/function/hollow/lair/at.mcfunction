# Macro: {yaw,far}
kill @e[type=marker,tag=mobs.spot]
scoreboard players set #fall mobs.x 0
$execute rotated $(yaw) 0 positioned ^ ^ ^$(far) align xz positioned ~0.5 ~7 ~0.5 if loaded ~ ~ ~ run function mobs:hollow/floor {most:16}
execute at @e[type=marker,tag=mobs.spot,limit=1] run function mobs:hollow/lair/rate
