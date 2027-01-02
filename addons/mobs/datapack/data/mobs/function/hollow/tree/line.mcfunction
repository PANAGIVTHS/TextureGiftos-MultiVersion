# Macro: {yaw}. From them in this direction, along the ground, up and down with it
scoreboard players set #ray mobs.x 24
$execute rotated ~$(yaw) 0 align y positioned ~ ~0.5 ~ run function mobs:hollow/tree/on
