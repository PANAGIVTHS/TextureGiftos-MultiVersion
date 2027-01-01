# It is in
kill @e[type=marker,tag=mobs.hole,distance=..12]
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..4] if score @s phantom.id = #new mobs.id run data modify entity @s NoGravity set value 0b
tag @s remove mobs.climbing
tag @s remove mobs.through
scoreboard players set @s mobs.squeezed 15
tag @s remove mobs.bashing
tag @s remove mobs.still
tag @s remove mobs.busy
tag @s remove mobs.no_way
scoreboard players set @s mobs.wait 0
function mobs:hollow/thaw
function mobs:hollow/forget_way
execute if entity @s[tag=mobs.angry] run return 0
# Nobody heard it. It goes on from here
function mobs:hollow/nowhere
