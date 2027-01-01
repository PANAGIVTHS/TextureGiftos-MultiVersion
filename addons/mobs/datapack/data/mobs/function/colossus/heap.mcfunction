# A heap of bones, until somebody comes too close
function mobs:colossus/anim/wake/play
tag @s add mobs.locked
tag @s add mobs.silent
tag @s add mobs.posted
tag @s remove mobs.called
function mobs:rig/hide
function mobs:rig/no_labels
attribute @s armor base set 28
tag @s add mobs.held_still
