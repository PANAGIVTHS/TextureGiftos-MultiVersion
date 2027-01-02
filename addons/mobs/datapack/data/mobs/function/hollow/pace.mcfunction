# As what walks, at it: how fast is it
attribute @s movement_speed modifier remove mobs:sneak
execute if entity @n[type=mannequin,tag=mobs.hollow,tag=mobs.stalking,tag=!mobs.angry,tag=!mobs.strides,scores={mobs.slips=..0},distance=..3] run attribute @s movement_speed modifier add mobs:sneak -0.33 add_multiplied_total
