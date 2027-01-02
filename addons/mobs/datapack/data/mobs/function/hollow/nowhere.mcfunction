# Forget where it was going
execute if entity @s[tag=mobs.up] run function mobs:hollow/up/drop
tag @s remove mobs.arrived
tag @s remove mobs.trapped
tag @s remove mobs.restless
tag @s remove mobs.posing
tag @s remove mobs.looming
tag @s remove mobs.at_window
tag @s remove mobs.at_door
tag @s remove mobs.at_light
tag @s remove mobs.at_tree
tag @s remove mobs.at_corner
tag @s remove mobs.slipped
tag @s remove mobs.at_bed
tag @s remove mobs.at_home
tag @s remove mobs.house_empty
tag @s remove mobs.climbs
tag @s remove mobs.hangs
tag @s remove mobs.woke
tag @s remove mobs.unseen
tag @s remove mobs.noticed
tag @s remove mobs.has_way
tag @s remove mobs.no_way
