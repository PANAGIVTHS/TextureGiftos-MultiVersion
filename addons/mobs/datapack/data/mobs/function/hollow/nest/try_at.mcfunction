# Macro: {yaw,far}
scoreboard players set #fall mobs.x 0
$execute rotated $(yaw) 0 positioned ^ ^ ^$(far) align xz positioned ~0.5 ~4 ~0.5 if loaded ~ ~ ~ run function mobs:hollow/floor {most:12}
