# Every second, while a body lies somewhere: did somebody find it?
scoreboard players set #free mobs.x 0
execute at @n[type=mannequin,tag=mobs.corpse,tag=!mobs.sinks,distance=..96] positioned ~ ~0.6 ~ as @a[gamemode=!creative,gamemode=!spectator,distance=..96] run function mobs:hollow/kill/seen
execute if score #free mobs.x matches 0 run return 0
# It is its food. Here it comes
playsound minecraft:entity.warden.nearby_closer hostile @a ~ ~ ~ 3 0.5
tag @s add mobs.fed
tag @s add mobs.again
tag @s add mobs.curious
execute if entity @s[tag=mobs.locked,tag=!mobs.stalking] run playsound minecraft:block.roots.break hostile @a ~ ~ ~ 3 0.5
tag @s remove mobs.busy
