tag @s remove mobs.posted
tag @s remove mobs.silent
tag @s remove mobs.called
function mobs:rig/show
function mobs:rig/labels
attribute @s armor base set $COLOSSUS_ARMOR
function mobs:colossus/anim/wake/play
tag @s add mobs.locked
title @a[distance=..40] actionbar {text:"The bones remember who they were",color:"light_purple"}
