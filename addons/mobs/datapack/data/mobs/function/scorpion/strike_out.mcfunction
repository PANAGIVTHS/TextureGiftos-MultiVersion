tag @s remove mobs.sanded
function mobs:more/body_back {body:$SCORPION_HITBOX,walks:0.4}
tag @s remove mobs.silent
tag @s remove mobs.called
function mobs:rig/show
function mobs:rig/labels
attribute @s armor base set $SCORPION_ARMOR
function mobs:scorpion/anim/emerge/play
