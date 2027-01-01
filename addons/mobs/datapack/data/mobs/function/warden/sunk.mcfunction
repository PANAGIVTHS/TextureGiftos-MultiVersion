# Under the ground. The earth trembles where he comes up
tag @s add mobs.sunken
function mobs:rig/hide
function mobs:rig/no_labels
attribute @s armor base set 30
# Nothing of him is left above: no body to bump into, and nothing to hit
function mobs:warden/anim/under/play
function mobs:warden/size {body:0.1,walks:0.1}
scoreboard players operation #id mobs.id = @s mobs.id
execute as @e[type=magma_cube,tag=mobs.box,distance=..12] if score @s mobs.id = #id mobs.id run scoreboard players set @s mobs.time -1000
