tag @s add mobs.angry
tag @s remove mobs.busy
tag @s remove mobs.still
tag @s remove mobs.watched
tag @s remove mobs.fed
tag @s remove mobs.again
tag @s remove mobs.drags
tag @s remove mobs.wounded
function mobs:hollow/nowhere
scoreboard players set @s mobs.state 0
scoreboard players set @s mobs.wait 0
function mobs:hollow/thaw
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..3] if score @s phantom.id = #new mobs.id at @s run function mobs:hollow/pace
