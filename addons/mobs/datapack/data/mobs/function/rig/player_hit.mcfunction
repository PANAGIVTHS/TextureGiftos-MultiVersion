# As a player who just hurt something. At once, and not only in the next tick, so that other addons still see what kind of hit it was
advancement revoke @s only mobs:hit
tag @s add mobs.hitter
execute at @s as @e[type=magma_cube,tag=mobs.box,distance=..64] at @s run function mobs:rig/player_hit_box
execute if score @s mobs.axe matches 1 at @s as @e[type=mannequin,tag=mobs.guarding,distance=..8,nbt={HurtTime:10s}] at @s run function mobs:rig/player_hit_guard
tag @s remove mobs.hitter
