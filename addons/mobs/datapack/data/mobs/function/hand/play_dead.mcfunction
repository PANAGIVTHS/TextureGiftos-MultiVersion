# Somebody lost it here
function mobs:hand/anim/limp/play
tag @s add mobs.locked
tag @s add mobs.silent
tag @s add mobs.limp
tag @s remove mobs.called
function mobs:rig/hide
function mobs:rig/no_labels
