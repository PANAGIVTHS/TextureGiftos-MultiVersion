# After it had something else in its hand
data modify storage mobs: look set value {}
execute on passengers if entity @s[tag=mobs.is_face] run data modify storage mobs: look set from entity @s data.look
function mobs:skinwalker/wear
