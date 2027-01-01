# Only a scarecrow
function mobs:scarecrow/anim/post/play
tag @s add mobs.locked
tag @s add mobs.silent
tag @s add mobs.posted
tag @s remove mobs.called
function mobs:rig/hide
function mobs:rig/no_labels
