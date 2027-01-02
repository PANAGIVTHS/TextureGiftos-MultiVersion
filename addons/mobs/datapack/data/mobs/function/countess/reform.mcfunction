tag @s remove mobs.still
tag @s remove mobs.sunk
function mobs:more/body_back {body:$COUNTESS_HITBOX,walks:1.04}
tag @s remove mobs.silent
function mobs:rig/show
function mobs:rig/labels
attribute @s armor base set $COUNTESS_ARMOR
function mobs:countess/anim/gather/play
tag @s add mobs.locked
