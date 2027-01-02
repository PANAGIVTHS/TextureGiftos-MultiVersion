# Macro: {x,y,z}. Not in its first ticks, see rig/box
$execute as @e[type=magma_cube,tag=mobs.box_head,distance=..16,scores={mobs.time=4..}] if score @s mobs.id = #id mobs.id run tp @s ^$(x) ^$(y) ^$(z)
