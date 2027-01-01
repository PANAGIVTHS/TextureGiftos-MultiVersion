scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..3] if score @s phantom.id = #new mobs.id at @s run function mobs:hollow/pace
execute if score @s mobs.full matches 1.. run scoreboard players remove @s mobs.full 20
execute if score @s mobs.fled matches 1.. run scoreboard players remove @s mobs.fled 20
# A tree that is not hungry does not care who walks by
execute unless entity @s[tag=mobs.stalking] unless score @s mobs.full matches 1.. if entity @a[gamemode=!creative,gamemode=!spectator,distance=..28] run tag @s add mobs.curious
execute if entity @s[tag=mobs.stalking,tag=!mobs.angry,tag=!mobs.at_bed,tag=!mobs.unseen] run function mobs:hollow/bed/check
execute if entity @s[tag=mobs.stalking,tag=!mobs.angry] run function mobs:hollow/sound/all
execute unless entity @s[tag=mobs.angry] run return 0
execute store result score #health mobs.x run data get entity @s Health
execute if score #health mobs.x matches ..32 unless score @s mobs.fled matches 1.. run function mobs:hollow/hunt/wound
