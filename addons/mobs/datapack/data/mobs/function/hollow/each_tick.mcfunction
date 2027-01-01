execute if score #hurt mobs.hurt matches 9.. run tag @s add mobs.angry
execute if score #hurt mobs.hurt matches 9.. run tag @s remove mobs.watched
execute if entity @s[tag=mobs.stalking,tag=!mobs.angry] run function mobs:hollow/stalk
execute if entity @s[tag=mobs.angry,tag=mobs.frozen] run function mobs:hollow/thaw
execute if entity @s[tag=mobs.angry] run scoreboard players add @s mobs.state 1
execute if entity @s[tag=mobs.held] run function mobs:hollow/hold
