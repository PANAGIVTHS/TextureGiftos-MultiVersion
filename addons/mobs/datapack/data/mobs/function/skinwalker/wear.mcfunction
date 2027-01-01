# As the body, with look.worn in storage mobs: that is what it wears now
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..8] if score @s phantom.id = #new mobs.id at @s run function mobs:skinwalker/wear_as
