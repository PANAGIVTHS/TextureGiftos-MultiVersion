# As a mob that is under the ground or up in the air: nothing to bump into, and nothing to hit
attribute @s scale base set 0.0625
function mobs:more/walks_as {walks:0.0625}
# The cubes that take its hits stay far below as long as it has this tag, see rig/box_tick
tag @s add mobs.gone
data modify entity @s Invulnerable set value 1b
