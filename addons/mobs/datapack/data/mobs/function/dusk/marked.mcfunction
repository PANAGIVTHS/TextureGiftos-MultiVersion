# As whoever carries marks, at it: one or two violet rings show how many
scoreboard players remove @s mobs.marked 1
execute if score @s mobs.marked matches ..0 run scoreboard players set @s mobs.blight 0
execute if score #beat4 mobs.time matches 0 if score @s mobs.blight matches 1.. run particle minecraft:dust{color:[0.65,0.3,1.0],scale:0.9} ~ ~0.5 ~ 0.35 0.05 0.35 0 6
execute if score #beat4 mobs.time matches 0 if score @s mobs.blight matches 2.. run particle minecraft:dust{color:[0.95,0.6,1.0],scale:1.1} ~ ~1.3 ~ 0.35 0.05 0.35 0 8
