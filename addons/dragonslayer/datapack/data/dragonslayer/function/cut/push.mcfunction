# Like Minecraft: half of the speed it has, plus half a block per tick for each level, less with
# knockback resistance. The hit itself has already lifted it off the ground.
scoreboard players set #power dragonslayer 1000
execute store result score #part dragonslayer run attribute @s minecraft:knockback_resistance get 1000
scoreboard players operation #power dragonslayer -= #part dragonslayer
execute if score #power dragonslayer matches ..0 run return 0
scoreboard players operation #power dragonslayer *= #knockback dragonslayer
data modify storage dragonslayer: mob.Motion set from entity @s Motion
execute store result score #part dragonslayer run data get entity @s Motion[0] 500
scoreboard players operation #push dragonslayer = #push_x dragonslayer
scoreboard players operation #push dragonslayer *= #power dragonslayer
scoreboard players operation #push dragonslayer /= #1000 dragonslayer
execute store result storage dragonslayer: mob.Motion[0] double 0.001 run scoreboard players operation #push dragonslayer += #part dragonslayer
execute store result score #part dragonslayer run data get entity @s Motion[2] 500
scoreboard players operation #push dragonslayer = #push_z dragonslayer
scoreboard players operation #push dragonslayer *= #power dragonslayer
scoreboard players operation #push dragonslayer /= #1000 dragonslayer
execute store result storage dragonslayer: mob.Motion[2] double 0.001 run scoreboard players operation #push dragonslayer += #part dragonslayer
