# Every second: when does it go home? It does not go out by day, and never too far
execute unless score @s mobs.home_y = @s mobs.home_y run function mobs:hollow/nest/here
tag @s remove mobs.by_day
execute if dimension minecraft:overworld if score #day mobs.time matches 1 run tag @s add mobs.by_day
execute if score @s mobs.called matches 1.. run scoreboard players remove @s mobs.called 1
function mobs:hollow/nest/far
# It gives up a hunt that leads it far away
execute if entity @s[tag=mobs.angry] if score #home mobs.x matches $HOLLOW_LEASH.. run scoreboard players set @s mobs.state 400
execute if entity @s[tag=mobs.angry] run return 0
execute if entity @s[tag=mobs.fed] run return 0
execute if entity @s[tag=mobs.wounded] run return 0
execute if entity @s[tag=mobs.climbing] run return 0
execute if entity @s[tag=mobs.homing] run return 0
execute if entity @s[tag=mobs.baits] run return 0
execute if entity @s[tag=mobs.stalking,tag=mobs.by_day] run return run tag @s add mobs.homesick
execute if entity @s[tag=mobs.stalking] if score #home mobs.x matches $HOLLOW_RANGE.. run return run tag @s add mobs.homesick
execute if entity @s[tag=!mobs.stalking] if score #home mobs.x matches 700.. run return run tag @s add mobs.homesick
function mobs:hollow/bait/maybe
