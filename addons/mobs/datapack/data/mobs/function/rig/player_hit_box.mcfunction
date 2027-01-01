execute store result score #left mobs.x run data get entity @s Health 10
execute if score #left mobs.x matches 10240.. run return 0
scoreboard players set #mine mobs.x 0
execute on attacker if entity @s[tag=mobs.hitter] run scoreboard players set #mine mobs.x 1
execute if score #mine mobs.x matches 1 run function mobs:rig/relay
execute if score #mine mobs.x matches 1 run data modify entity @s Health set value 1024f
