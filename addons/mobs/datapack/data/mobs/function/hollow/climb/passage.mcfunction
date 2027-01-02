# As the body: which way does the hole go, and which way does it look?
execute on passengers if entity @s[tag=mobs.lead] store result score #turn mobs.x run data get entity @s Rotation[0]
scoreboard players add #turn mobs.x 720
scoreboard players operation #turn mobs.x %= #360 mobs.x
scoreboard players set #axis mobs.x 0
execute at @n[type=marker,tag=mobs.hole] if block ~-1 ~ ~ #mobs:open if block ~1 ~ ~ #mobs:open unless block ~ ~ ~-1 #mobs:open run scoreboard players set #axis mobs.x 1
execute at @n[type=marker,tag=mobs.hole] if block ~-1 ~ ~ #mobs:open if block ~-1 ~-1 ~ #mobs:open if block ~1 ~ ~ #mobs:open if block ~1 ~-1 ~ #mobs:open run scoreboard players set #axis mobs.x 1
execute at @n[type=marker,tag=mobs.hole] if block ~-1 ~ ~ #mobs:open if block ~-1 ~1 ~ #mobs:open if block ~1 ~ ~ #mobs:open if block ~1 ~1 ~ #mobs:open unless block ~ ~1 ~ #mobs:open run scoreboard players set #axis mobs.x 1
execute if score #axis mobs.x matches 0 run scoreboard players set #yaw mobs.x 0
execute if score #axis mobs.x matches 0 if score #turn mobs.x matches 90..269 run scoreboard players set #yaw mobs.x 180
execute if score #axis mobs.x matches 1 run scoreboard players set #yaw mobs.x 90
execute if score #axis mobs.x matches 1 if score #turn mobs.x matches 180.. run scoreboard players set #yaw mobs.x 270
