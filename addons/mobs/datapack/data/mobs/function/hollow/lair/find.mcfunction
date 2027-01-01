# As it: the darkest place under trees around here, away from people. It gets a marker with mobs.lair
kill @e[type=marker,tag=mobs.lair]
scoreboard players set #best mobs.x 0
scoreboard players set #tries mobs.x 40
function mobs:hollow/lair/try
tag @s remove mobs.has_lair
execute if entity @e[type=marker,tag=mobs.lair] run tag @s add mobs.has_lair
