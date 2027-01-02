tag @s remove mobs.still
tag @s remove mobs.sunk
function mobs:more/body_back {body:$ANTLERED_HITBOX,walks:1.28}
tag @s remove mobs.silent
function mobs:rig/show
function mobs:rig/labels
attribute @s armor base set $ANTLERED_ARMOR
function mobs:antlered/anim/root_out/play
tag @s add mobs.locked
