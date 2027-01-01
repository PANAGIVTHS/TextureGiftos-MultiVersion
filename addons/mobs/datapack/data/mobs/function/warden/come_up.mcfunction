tag @s remove mobs.sunken
function mobs:more/body_back {body:$WARDEN_HITBOX,walks:1.28}
function mobs:rig/show
function mobs:rig/labels
execute unless entity @s[tag=mobs.broken] run attribute @s armor base set $WARDEN_ARMOR
execute if entity @s[tag=mobs.broken] run attribute @s armor base set 3
function mobs:warden/anim/rise/play
tag @s add mobs.locked
