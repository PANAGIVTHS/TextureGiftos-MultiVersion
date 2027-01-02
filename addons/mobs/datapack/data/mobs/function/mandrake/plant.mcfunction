# Only its leaves are above the ground
function mobs:mandrake/anim/planted/play
tag @s add mobs.locked
tag @s add mobs.silent
tag @s add mobs.planted
tag @s remove mobs.called
function mobs:rig/hide
function mobs:rig/no_labels
function mobs:more/no_body
