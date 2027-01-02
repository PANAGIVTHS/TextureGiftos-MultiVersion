scoreboard players remove #tries mobs.x 1
execute if score #tries mobs.x matches ..0 run return 0
# Mostly the walls that stand between it and them, now and then one beside them
scoreboard players operation #yaw mobs.x = #way mobs.x
execute if predicate {condition:"random_chance",type:"random_chance",chance:0.15} run scoreboard players add #yaw mobs.x 90
execute if predicate {condition:"random_chance",type:"random_chance",chance:0.15} run scoreboard players remove #yaw mobs.x 90
execute if score #yaw mobs.x matches 360.. run scoreboard players remove #yaw mobs.x 360
execute if score #yaw mobs.x matches ..-1 run scoreboard players add #yaw mobs.x 360
execute store result storage mobs: corner.yaw int 1 run scoreboard players get #yaw mobs.x
execute if score #tries mobs.x matches 15.. store result storage mobs: corner.across int 1 run random value -4..4
execute unless score #tries mobs.x matches 15.. store result storage mobs: corner.across int 1 run random value -14..14
execute if score #tries mobs.x matches 15.. store result storage mobs: corner.along int 1 run random value -3..1
execute unless score #tries mobs.x matches 15.. store result storage mobs: corner.along int 1 run random value -8..8
function mobs:hollow/corner/start with storage mobs: corner
execute unless entity @e[type=marker,tag=mobs.spot] run function mobs:hollow/corner/try
