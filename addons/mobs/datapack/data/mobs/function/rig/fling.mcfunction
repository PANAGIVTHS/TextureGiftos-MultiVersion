# Where a shot starts (tag mobs.new_shot). Macro: {power}. Throws it at whoever has the tag mobs.aim, or straight ahead
$execute if entity @e[tag=mobs.aim] facing entity @e[tag=mobs.aim,limit=1,sort=nearest] eyes run summon marker ^ ^ ^$(power) {Tags:["mobs.way"]}
$execute unless entity @e[tag=mobs.aim] run summon marker ^ ^ ^$(power) {Tags:["mobs.way"]}
# Gravity pulls it down on the way
execute if entity @e[tag=mobs.aim,distance=9..14] as @e[type=marker,tag=mobs.way] at @s run tp @s ~ ~0.08 ~
execute if entity @e[tag=mobs.aim,distance=14..] as @e[type=marker,tag=mobs.way] at @s run tp @s ~ ~0.15 ~
execute store result score #x mobs.x run data get entity @e[type=marker,tag=mobs.way,limit=1] Pos[0] 1000
execute store result score #y mobs.x run data get entity @e[type=marker,tag=mobs.way,limit=1] Pos[1] 1000
execute store result score #z mobs.x run data get entity @e[type=marker,tag=mobs.way,limit=1] Pos[2] 1000
execute store result score #x0 mobs.x run data get entity @e[tag=mobs.new_shot,limit=1] Pos[0] 1000
execute store result score #y0 mobs.x run data get entity @e[tag=mobs.new_shot,limit=1] Pos[1] 1000
execute store result score #z0 mobs.x run data get entity @e[tag=mobs.new_shot,limit=1] Pos[2] 1000
data modify storage mobs: motion set value [0d,0d,0d]
execute store result storage mobs: motion[0] double 0.001 run scoreboard players operation #x mobs.x -= #x0 mobs.x
execute store result storage mobs: motion[1] double 0.001 run scoreboard players operation #y mobs.x -= #y0 mobs.x
execute store result storage mobs: motion[2] double 0.001 run scoreboard players operation #z mobs.x -= #z0 mobs.x
data modify entity @e[tag=mobs.new_shot,limit=1] Motion set from storage mobs: motion
tag @e[tag=mobs.new_shot] remove mobs.new_shot
kill @e[type=marker,tag=mobs.way]
tag @e[tag=mobs.aim] remove mobs.aim
