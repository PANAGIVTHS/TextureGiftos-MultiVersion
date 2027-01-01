# Another pose, for when you look again. Far away it is more of a tree, up close it hides less
execute store result score #pose mobs.x run random value 1..2
execute if score @s mobs.low matches 1 if score #pose mobs.x matches 1 run return run function mobs:hollow/anim/crouch/play
execute if score @s mobs.low matches 1 run return run function mobs:hollow/anim/folded/play
execute if score @s mobs.low matches 2 run return run function mobs:hollow/anim/squeeze_idle/play
execute store result score #pose mobs.x run random value 3..13
execute unless entity @a[gamemode=!creative,gamemode=!spectator,distance=..14] store result score #pose mobs.x run random value 0..8
execute if score #pose mobs.x matches 0 run function mobs:hollow/anim/wave/play
execute if score #pose mobs.x matches 13 run function mobs:hollow/anim/wave/play
execute if score #pose mobs.x matches 1 run function mobs:hollow/anim/tree/play
execute if score #pose mobs.x matches 2 run function mobs:hollow/anim/still1/play
execute if score #pose mobs.x matches 3 run function mobs:hollow/anim/tall/play
execute if score #pose mobs.x matches 4 run function mobs:hollow/anim/lean/play
execute if score #pose mobs.x matches 5 run function mobs:hollow/anim/folded/play
execute if score #pose mobs.x matches 6 run function mobs:hollow/anim/beckon/play
execute if score #pose mobs.x matches 7 run function mobs:hollow/anim/still2/play
execute if score #pose mobs.x matches 8 run function mobs:hollow/anim/still3/play
execute if score #pose mobs.x matches 9 run function mobs:hollow/anim/still4/play
execute if score #pose mobs.x matches 10 run function mobs:hollow/anim/crouch/play
execute if score #pose mobs.x matches 11 run function mobs:hollow/anim/hides/play
execute if score #pose mobs.x matches 12 run function mobs:hollow/anim/still3/play
playsound minecraft:block.creaking_heart.idle hostile @a[distance=..24] ~ ~ ~ 1 0.5
playsound minecraft:block.wood.step hostile @a[distance=..24] ~ ~ ~ 0.8 0.5
