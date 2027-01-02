# As the head, at it: the middle of it is 0.6 blocks above its neck, whichever way it is turned. All in thousandths
execute store result score #qx mobs.x run data get entity @s transformation.left_rotation[0] 1000
execute store result score #qy mobs.x run data get entity @s transformation.left_rotation[1] 1000
execute store result score #qz mobs.x run data get entity @s transformation.left_rotation[2] 1000
execute store result score #qw mobs.x run data get entity @s transformation.left_rotation[3] 1000
scoreboard players set #833 mobs.x 833
# left: 1.2 (xy - zw)
scoreboard players operation #hx mobs.x = #qx mobs.x
scoreboard players operation #hx mobs.x *= #qy mobs.x
scoreboard players operation #q mobs.x = #qz mobs.x
scoreboard players operation #q mobs.x *= #qw mobs.x
scoreboard players operation #hx mobs.x -= #q mobs.x
scoreboard players operation #hx mobs.x /= #833 mobs.x
# forward: 1.2 (yz + xw)
scoreboard players operation #hz mobs.x = #qy mobs.x
scoreboard players operation #hz mobs.x *= #qz mobs.x
scoreboard players operation #q mobs.x = #qx mobs.x
scoreboard players operation #q mobs.x *= #qw mobs.x
scoreboard players operation #hz mobs.x += #q mobs.x
scoreboard players operation #hz mobs.x /= #833 mobs.x
# up: 0.6 - 1.2 (xx + zz), and half a cube down, which is 0.6
scoreboard players operation #hy mobs.x = #qx mobs.x
scoreboard players operation #hy mobs.x *= #qx mobs.x
scoreboard players operation #q mobs.x = #qz mobs.x
scoreboard players operation #q mobs.x *= #qz mobs.x
scoreboard players operation #hy mobs.x += #q mobs.x
scoreboard players operation #hy mobs.x /= #833 mobs.x
scoreboard players operation #hy mobs.x *= #-1 mobs.x
execute store result score #q mobs.x run data get entity @s transformation.translation[0] 1000
execute store result storage mobs: head.x double 0.001 run scoreboard players operation #hx mobs.x += #q mobs.x
execute store result score #q mobs.x run data get entity @s transformation.translation[1] 1000
execute store result storage mobs: head.y double 0.001 run scoreboard players operation #hy mobs.x += #q mobs.x
execute store result score #q mobs.x run data get entity @s transformation.translation[2] 1000
execute store result storage mobs: head.z double 0.001 run scoreboard players operation #hz mobs.x += #q mobs.x
execute rotated ~ 0 run function mobs:hollow/head_to with storage mobs: head
