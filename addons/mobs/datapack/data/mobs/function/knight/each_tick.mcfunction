execute if score @s phantom.guard matches 1 unless entity @s[tag=mobs.guarding] run function mobs:knight/shield_up
execute unless score @s phantom.guard matches 1 if entity @s[tag=mobs.guarding] run function mobs:knight/shield_down
