summon snowball ~ ~ ~ {Tags:["mobs.new_rock"],Item:{id:"minecraft:snowball",count:1,components:{"minecraft:item_model":"minecraft:air"}},Passengers:[{id:"minecraft:item_display",Tags:["mobs.rock"],teleport_duration:1,item:{id:"minecraft:stick",count:1,components:{"minecraft:item_model":"mobs:troll/boulder"}},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[$SIZEf,$SIZEf,$SIZEf]}}]}
# At whoever scripts/troll.phantom aims at, or straight ahead
execute if entity @e[tag=mobs.aim] facing entity @e[tag=mobs.aim,limit=1,sort=nearest] eyes run summon marker ^ ^ ^1.3 {Tags:["mobs.way"]}
execute unless entity @e[tag=mobs.aim] run summon marker ^ ^ ^1.3 {Tags:["mobs.way"]}
# Gravity pulls it down on the way
execute if entity @e[tag=mobs.aim,distance=9..14] as @e[type=marker,tag=mobs.way] at @s run tp @s ~ ~0.08 ~
execute if entity @e[tag=mobs.aim,distance=14..] as @e[type=marker,tag=mobs.way] at @s run tp @s ~ ~0.15 ~
execute store result score #x mobs.x run data get entity @e[type=marker,tag=mobs.way,limit=1] Pos[0] 1000
execute store result score #y mobs.x run data get entity @e[type=marker,tag=mobs.way,limit=1] Pos[1] 1000
execute store result score #z mobs.x run data get entity @e[type=marker,tag=mobs.way,limit=1] Pos[2] 1000
execute store result score #x0 mobs.x run data get entity @e[type=snowball,tag=mobs.new_rock,limit=1] Pos[0] 1000
execute store result score #y0 mobs.x run data get entity @e[type=snowball,tag=mobs.new_rock,limit=1] Pos[1] 1000
execute store result score #z0 mobs.x run data get entity @e[type=snowball,tag=mobs.new_rock,limit=1] Pos[2] 1000
data modify storage mobs: motion set value [0d,0d,0d]
execute store result storage mobs: motion[0] double 0.001 run scoreboard players operation #x mobs.x -= #x0 mobs.x
execute store result storage mobs: motion[1] double 0.001 run scoreboard players operation #y mobs.x -= #y0 mobs.x
execute store result storage mobs: motion[2] double 0.001 run scoreboard players operation #z mobs.x -= #z0 mobs.x
data modify entity @e[type=snowball,tag=mobs.new_rock,limit=1] Motion set from storage mobs: motion
tag @e[type=snowball,tag=mobs.new_rock] remove mobs.new_rock
kill @e[type=marker,tag=mobs.way]
tag @e[tag=mobs.aim] remove mobs.aim
