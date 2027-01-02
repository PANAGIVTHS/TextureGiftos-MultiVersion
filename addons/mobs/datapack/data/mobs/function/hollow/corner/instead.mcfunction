# Is there a corner? Then that, and not the window
tag @e[type=marker,tag=mobs.spot] add mobs.first_idea
tag @e[type=marker,tag=mobs.spot] remove mobs.spot
function mobs:hollow/corner/find
execute if entity @e[type=marker,tag=mobs.spot] run function mobs:hollow/corner/not_window
execute unless entity @e[type=marker,tag=mobs.spot] run tag @e[type=marker,tag=mobs.first_idea] add mobs.spot
execute unless entity @e[type=marker,tag=mobs.spot,tag=!mobs.first_idea] run tag @e[type=marker,tag=mobs.first_idea] remove mobs.first_idea
kill @e[type=marker,tag=mobs.first_idea]
