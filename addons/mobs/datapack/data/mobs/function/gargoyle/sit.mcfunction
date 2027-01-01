# Stone, and hardly anything gets through
function mobs:gargoyle/anim/statue/play
tag @s add mobs.locked
tag @s add mobs.silent
tag @s add mobs.stone
tag @s remove mobs.called
function mobs:rig/hide
function mobs:rig/no_labels
attribute @s armor base set 26
