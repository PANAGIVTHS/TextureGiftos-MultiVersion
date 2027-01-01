# Another pose, for when you look again. The closer it is, the less it hides
execute store result score #pose mobs.x run random value 1..3
execute if entity @a[gamemode=!creative,gamemode=!spectator,distance=..8] run scoreboard players add #pose mobs.x 1
execute unless entity @a[gamemode=!creative,gamemode=!spectator,distance=..18] run scoreboard players set #pose mobs.x 1
execute if score #pose mobs.x matches 1 run function mobs:hollow/anim/still1/play
execute if score #pose mobs.x matches 2 run function mobs:hollow/anim/still2/play
execute if score #pose mobs.x matches 3 run function mobs:hollow/anim/still3/play
execute if score #pose mobs.x matches 4 run function mobs:hollow/anim/still4/play
playsound minecraft:block.creaking_heart.idle hostile @a[distance=..24] ~ ~ ~ 1 0.5
playsound minecraft:block.wood.step hostile @a[distance=..24] ~ ~ ~ 0.8 0.5
