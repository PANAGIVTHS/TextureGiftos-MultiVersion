tag @s remove mobs.heap
attribute @s armor base set $ARMOR_ARMOR
attribute @s knockback_resistance base set 0.6
function mobs:more/heal {by:75,to:75}
function mobs:armor/anim/rebuild/play
tag @s add mobs.locked
