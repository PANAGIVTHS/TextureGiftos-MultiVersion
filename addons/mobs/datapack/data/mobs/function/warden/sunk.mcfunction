# Under the ground. The earth trembles where he comes up
tag @s add mobs.sunken
function mobs:rig/hide
function mobs:rig/no_labels
attribute @s armor base set 30
# Nothing of him is left above: no body to bump into, and nothing to hit
function mobs:warden/anim/under/play
function mobs:more/no_body
