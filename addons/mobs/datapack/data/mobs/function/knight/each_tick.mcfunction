execute if score @s mobs.wait matches 1.. run function mobs:knight/no_shield
execute if score @s phantom.guard matches 1 unless entity @s[tag=mobs.guarding] run function mobs:knight/shield_up
execute unless score @s phantom.guard matches 1 if entity @s[tag=mobs.guarding] run function mobs:knight/shield_down
execute if entity @s[tag=mobs.stunned] run function mobs:parry/tick
execute if score @s mobs.state matches 1.. run function mobs:knight/wind_up_tick
execute if score @s mobs.rest matches 1.. run scoreboard players remove @s mobs.rest 1
execute if score @s mobs.near matches 1.. run function mobs:knight/group_tick
