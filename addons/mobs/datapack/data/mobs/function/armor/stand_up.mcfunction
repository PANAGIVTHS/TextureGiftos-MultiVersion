tag @s remove mobs.heap
attribute @s armor base set $ARMOR_ARMOR
attribute @s knockback_resistance base set 0.6
effect give @s instant_health 1 2 true
function mobs:armor/anim/rebuild/play
tag @s add mobs.locked
