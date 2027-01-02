# It does not hide any more
execute if entity @s[tag=mobs.frozen,tag=!mobs.bashing] run function mobs:hollow/thaw
# Who hides from it does not get rid of it by waiting
execute unless score @s mobs.hides matches 3.. run scoreboard players add @s mobs.state 1
execute if score #beat4 mobs.time matches 0 run function mobs:hollow/hunt/senses
# A closed door? Not for long
execute if entity @s[tag=!mobs.busy,tag=!mobs.bashing] run function mobs:hollow/door
# Gets nowhere for a second and a half
execute if entity @s[tag=mobs.busy] run scoreboard players set @s mobs.wait 0
execute if score #beat4 mobs.time matches 1 if score @s mobs.gait matches 0 run scoreboard players add @s mobs.wait 1
execute if score #beat4 mobs.time matches 1 if score @s mobs.gait matches 3 run scoreboard players add @s mobs.wait 1
execute if score #beat4 mobs.time matches 1 unless score @s mobs.gait matches 0 unless score @s mobs.gait matches 3 unless score @s mobs.gait matches 6 run scoreboard players set @s mobs.wait 0
execute if score @s mobs.wait matches 7.. run tag @s add mobs.no_way
