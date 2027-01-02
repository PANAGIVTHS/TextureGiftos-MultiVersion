# Macro: {yaw,across,along}
kill @e[type=marker,tag=mobs.foot]
scoreboard players set #fall mobs.x 0
$execute rotated $(yaw) 0 positioned ^$(across) ^ ^$(along) align xz positioned ~0.5 ~3 ~0.5 if loaded ~ ~ ~ run function mobs:hollow/corner/floor
scoreboard players set #steps mobs.x 24
$execute at @e[type=marker,tag=mobs.foot,limit=1] rotated $(yaw) 0 run function mobs:hollow/corner/ahead
