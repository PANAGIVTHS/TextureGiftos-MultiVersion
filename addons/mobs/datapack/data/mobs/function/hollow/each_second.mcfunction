execute if entity @s[tag=mobs.stalking,tag=!mobs.angry] run function mobs:hollow/stride
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..3] if score @s phantom.id = #new mobs.id at @s run function mobs:hollow/pace
execute unless entity @s[tag=mobs.tough] run function mobs:hollow/tough
function mobs:hollow/nest/second
execute if entity @s[tag=mobs.stalking] unless entity @s[tag=mobs.fed] unless entity @s[tag=mobs.wounded] run function mobs:hollow/hide/second
function mobs:hollow/haul/second
execute unless entity @s[tag=mobs.by_day] unless entity @s[tag=mobs.fed] unless entity @s[tag=mobs.wounded] run function mobs:hollow/hide/second
function mobs:hollow/haul/second
execute if entity @s[tag=mobs.baits] run function mobs:hollow/bait/waits
execute if score @s mobs.full matches 1.. run scoreboard players remove @s mobs.full 20
execute if score @s mobs.fled matches 1.. run scoreboard players remove @s mobs.fled 20
execute if entity @s[tag=!mobs.fed,tag=!mobs.angry,tag=!mobs.wounded,tag=!mobs.climbing] if entity @e[type=mannequin,tag=mobs.corpse,tag=!mobs.sinks,distance=..96] run function mobs:hollow/kill/found
execute if entity @s[tag=mobs.fed,tag=!mobs.angry,tag=!mobs.stalking] run function mobs:hollow/kill/guard
# A tree that is not hungry does not care who walks by
# By day it is only a tree, whoever walks by
execute unless entity @s[tag=mobs.stalking] unless entity @s[tag=mobs.by_day] unless entity @s[tag=mobs.homing] unless entity @s[tag=mobs.baits] unless score @s mobs.full matches 1.. if entity @a[gamemode=!creative,gamemode=!spectator,distance=..40] run tag @s add mobs.curious
execute if entity @s[tag=mobs.stalking,tag=!mobs.angry,tag=!mobs.at_bed,tag=!mobs.unseen] run function mobs:hollow/bed/check
execute if entity @s[tag=mobs.stalking,tag=!mobs.angry] run function mobs:hollow/sound/all
execute unless entity @s[tag=mobs.angry] run return 0
execute store result score #health mobs.x run data get entity @s Health
execute if score #health mobs.x matches ..200 unless score @s mobs.fled matches 1.. run function mobs:hollow/hunt/wound
