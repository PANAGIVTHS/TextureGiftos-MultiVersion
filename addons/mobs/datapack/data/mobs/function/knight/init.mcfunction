# As the new body: our own skin and cape, and what it wears
tag @s add mobs.mob
tag @s add mobs.knight
tag @s add phantom_unnoticed
data modify entity @s profile set value {texture:"mobs:entity/knight",cape:"mobs:entity/knight_cape",model:"wide"}
data merge entity @s {Silent:1b,CustomName:{text:"Ashen Knight",color:"white"},hide_description:1b}
attribute @s scale base set 1.1
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..2] if score @s phantom.id = #new mobs.id at @s run function mobs:knight/dress
function phantom:api/drops {carried:0.0,loot:["mobs:knight"]}
function phantom:api/assign {task:"mobs:knight"}
