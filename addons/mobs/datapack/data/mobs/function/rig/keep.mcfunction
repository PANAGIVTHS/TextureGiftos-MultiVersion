# As the lead of a mob that must not turn: parts turn along with what they ride on, so they are turned back
execute on vehicle unless entity @s[tag=mobs.kept] on passengers if entity @s[tag=mobs.lead] run data modify entity @s data.yaw set from entity @s Rotation[0]
execute on vehicle run tag @s add mobs.kept
function mobs:rig/keep_at with entity @s data
