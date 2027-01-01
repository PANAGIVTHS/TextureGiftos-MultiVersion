# As the new body. Nobody sees it, because its skin is empty: it is the hitbox, and the model rides on it
tag @s add mobs.mob
tag @s add mobs.troll
tag @s add phantom_unnoticed
data modify entity @s profile set value {texture:"mobs:entity/empty"}
data merge entity @s {Silent:1b,CustomName:{text:"Troll",color:"white"},hide_description:1b}
attribute @s scale base set $TROLL_SCALE
attribute @s armor base set 6
attribute @s knockback_resistance base set 0.8
# What walks is an invisible mob of the engine. As big as the body, so that it does not plan ways through narrow gaps
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..2] if score @s phantom.id = #new mobs.id run function mobs:troll/init_driver
scoreboard players set @s mobs.anim 0
scoreboard players set @s mobs.time 0
scoreboard players set @s mobs.red 0
scoreboard players add #next mobs.id 1
scoreboard players operation @s mobs.id = #next mobs.id
tag @s add mobs.new_mob
function mobs:troll/rig
tag @s remove mobs.new_mob
function phantom:api/set {name:"sprint_speed",value:2.1}
function phantom:api/drops {carried:0.0,loot:["mobs:troll"]}
function phantom:api/assign {task:"mobs:troll"}
