# The skin is off
scoreboard players set @s mobs.rest 0
tag @s remove mobs.sated
# It forgets what it was sent for
tag @s remove mobs.errand
tag @s remove mobs.dismissed
function mobs:skinwalker/own_face
