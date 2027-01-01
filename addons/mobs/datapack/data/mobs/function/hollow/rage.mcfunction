tag @s add mobs.angry
tag @s remove mobs.busy
tag @s remove mobs.watched
tag @s remove mobs.fed
tag @s remove mobs.drags
tag @s remove mobs.wounded
function mobs:hollow/nowhere
scoreboard players set @s mobs.state 0
scoreboard players set @s mobs.wait 0
function mobs:hollow/thaw
