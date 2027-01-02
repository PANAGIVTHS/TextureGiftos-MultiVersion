# One place after another, until one of them has a floor
scoreboard players remove #tries mobs.x 1
execute if score #tries mobs.x matches ..0 run return 0
execute store result storage mobs: spot.yaw int 1 run random value 100..260
execute store result score #far mobs.x run random value -2..3
scoreboard players operation #far mobs.x += @s mobs.near
execute store result storage mobs: spot.far int 1 run scoreboard players get #far mobs.x
# Somebody hides in the ground or on a pillar: it stays above them or below them
execute unless score @s mobs.hides matches 1.. run function mobs:hollow/around_at with storage mobs: spot
# They are high up or far down: then on the ground where it is itself
execute unless entity @e[type=marker,tag=mobs.spot] run function mobs:hollow/around_low with storage mobs: spot
execute unless entity @e[type=marker,tag=mobs.spot] run function mobs:hollow/around
