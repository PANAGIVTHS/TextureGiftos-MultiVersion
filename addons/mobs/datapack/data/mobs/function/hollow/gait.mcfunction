execute if entity @s[tag=mobs.climbing] run return run scoreboard players set @s mobs.low 1
execute if entity @s[tag=mobs.up] run return run scoreboard players set @s mobs.low 0
# How much room is there above it, here, ahead and behind? 0 = it can stand, 1 = bent over, 2 = flat on the ground
scoreboard players operation #was mobs.low = @s mobs.low
scoreboard players set #low mobs.low 0
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 run function mobs:hollow/headroom
scoreboard players operation @s mobs.low = #low mobs.low
execute if score #low mobs.low matches 1 run scoreboard players add @s mobs.gait 3
execute if score #low mobs.low matches 2 run scoreboard players add @s mobs.gait 6
execute if score #low mobs.low matches 0 run tag @s remove mobs.low
execute if score #low mobs.low matches 1.. run tag @s add mobs.low
execute if entity @s[tag=mobs.drags] if score #low mobs.low matches 0 run scoreboard players add @s mobs.gait 9
# The bar and the numbers come down with it
execute unless score #low mobs.low = #was mobs.low run function mobs:hollow/label
# It sneaks up on somebody
execute if entity @s[tag=mobs.stalking,tag=!mobs.angry,tag=!mobs.posing] if score @s mobs.gait matches 1.. run tag @s remove mobs.busy
execute if entity @s[tag=mobs.stalking,tag=!mobs.angry] if score #low mobs.low matches 0 unless score @s mobs.slips matches 1.. if score @s mobs.gait matches 1..2 run scoreboard players set @s mobs.gait 12
# The other walk, a little faster
execute if score @s mobs.gait matches 12 if entity @s[tag=mobs.strides] run scoreboard players set @s mobs.gait 13
execute if entity @s[tag=mobs.homing] if score @s mobs.gait matches 1..2 run scoreboard players set @s mobs.gait 13
# Where it waits, it has to fit
execute if entity @s[tag=mobs.stalking,tag=mobs.posing,tag=!mobs.angry,tag=!mobs.at_corner] unless score #low mobs.low = #was mobs.low run function mobs:hollow/pose
