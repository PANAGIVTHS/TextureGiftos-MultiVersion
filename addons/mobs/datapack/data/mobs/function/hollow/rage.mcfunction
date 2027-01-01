tag @s add mobs.angry
tag @s remove mobs.busy
tag @s remove mobs.watched
function mobs:hollow/nowhere
scoreboard players set @s mobs.state 0
scoreboard players set @s mobs.wait 0
function mobs:hollow/thaw
