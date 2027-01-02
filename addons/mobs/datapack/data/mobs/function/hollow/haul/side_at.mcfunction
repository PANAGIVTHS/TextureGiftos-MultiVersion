function mobs:hollow/haul/measure
execute unless score #high mobs.x matches 1.. run return 0
execute unless score #high mobs.x < #best mobs.x run return 0
scoreboard players operation #best mobs.x = #high mobs.x
kill @e[type=marker,tag=mobs.base]
summon marker ~ ~ ~ {Tags:["mobs.base"]}
rotate @n[type=marker,tag=mobs.base] ~ 0
