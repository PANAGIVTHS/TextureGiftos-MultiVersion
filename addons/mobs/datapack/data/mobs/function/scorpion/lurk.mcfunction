# Under the sand. Only the sting is to be seen, if you look for it
function mobs:scorpion/anim/buried/play
tag @s add mobs.locked
tag @s add mobs.silent
tag @s add mobs.sanded
tag @s remove mobs.called
function mobs:rig/hide
function mobs:rig/no_labels
function mobs:more/no_body
