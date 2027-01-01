attribute @s movement_speed modifier add mobs:frozen -1 add_multiplied_total
data modify entity @s Motion set value [0d,-0.1d,0d]
execute if data entity @s {NoGravity:1b} run data modify entity @s Motion set value [0d,0d,0d]
