scoreboard players remove @s mobs.wait 1
execute if score @s phantom.guard matches 1 run function mobs:knight/drop_guard
execute if score @s mobs.wait matches 1.. run return 0
tag @s remove mobs.no_shield
function mobs:knight/shield_down
playsound minecraft:item.armor.equip_iron hostile @a ~ ~ ~ 1 1
