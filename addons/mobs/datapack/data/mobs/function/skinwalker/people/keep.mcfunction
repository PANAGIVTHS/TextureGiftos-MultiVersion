# As a player, at them: their look goes to the end of the list, which holds 24
function mobs:skinwalker/study_player
execute store result storage mobs: who.pid int 1 run scoreboard players get @s mobs.pid
function mobs:skinwalker/people/forget with storage mobs: who
data modify storage mobs: faces append from storage mobs: look
execute if data storage mobs: faces[24] run data remove storage mobs: faces[0]
