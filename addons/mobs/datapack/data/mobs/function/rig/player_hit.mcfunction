# As a player who just hurt something. At once, and not only in the next tick, so that other addons still see what kind of hit it was
advancement revoke @s only mobs:hit
tag @s add mobs.hitter
execute at @s as @e[type=magma_cube,tag=mobs.box,distance=..64] at @s run function mobs:rig/player_hit_box
tag @s remove mobs.hitter
