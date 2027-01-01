# In the ground, and nobody sees it. Not even its name
function mobs:ghoul/anim/buried/play
tag @s add mobs.locked
tag @s add mobs.silent
tag @s add mobs.buried
tag @s remove mobs.tired
function mobs:rig/hide
function mobs:rig/no_labels
function mobs:more/no_body
