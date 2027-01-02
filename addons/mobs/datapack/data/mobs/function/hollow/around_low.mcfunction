# Macro: {yaw,far}. As it, at it: around them, but as high as it stands itself
kill @e[type=marker,tag=mobs.level]
$execute at @a[tag=mobs.prey,limit=1] rotated ~$(yaw) 0 positioned ^ ^ ^$(far) align xz run summon marker ~0.5 ~ ~0.5 {Tags:["mobs.level"]}
data modify entity @n[type=marker,tag=mobs.level,distance=..200] Pos[1] set from entity @s Pos[1]
scoreboard players set #fall mobs.x 0
execute at @n[type=marker,tag=mobs.level,distance=..200] positioned ~ ~5 ~ run function mobs:hollow/floor {most:11}
kill @e[type=marker,tag=mobs.level]
