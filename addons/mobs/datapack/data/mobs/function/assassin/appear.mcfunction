tag @s remove mobs.gone
effect clear @s invisibility
function mobs:rig/labels
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..3] if score @s phantom.id = #new mobs.id at @s run function mobs:assassin/dress
particle minecraft:dust{color:[0.45,0.2,0.75],scale:1.4} ~ ~1 ~ 0.3 0.7 0.3 0 30
playsound minecraft:entity.enderman.teleport hostile @a ~ ~ ~ 0.6 0.7
playsound minecraft:item.trident.return hostile @a ~ ~ ~ 1 1.6
