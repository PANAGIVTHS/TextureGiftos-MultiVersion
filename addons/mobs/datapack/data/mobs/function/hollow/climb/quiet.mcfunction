scoreboard players set #eye mobs.x 0
execute positioned ~ ~0.8 ~ as @a[distance=..64,gamemode=!spectator] run function mobs:hollow/eyes
execute if score #eye mobs.x matches ..1 rotated as @n[type=marker,tag=mobs.hole] positioned ^ ^0.6 ^1.2 as @a[distance=..64,gamemode=!spectator] run function mobs:hollow/eyes
tag @s remove mobs.still
execute if score #eye mobs.x matches 1.. run tag @s add mobs.still
execute if score #eye mobs.x matches 2 unless entity @s[tag=mobs.noticing] run function mobs:hollow/glance
execute if score #eye mobs.x matches 2 run scoreboard players add @s mobs.rest 2
execute if score #eye mobs.x matches 0 run tag @s remove mobs.noticing
execute if score @s mobs.rest matches $HOLLOW_STARE.. run tag @s add mobs.angry
execute if score @s mobs.glance matches $HOLLOW_GLANCES.. run tag @s add mobs.angry
