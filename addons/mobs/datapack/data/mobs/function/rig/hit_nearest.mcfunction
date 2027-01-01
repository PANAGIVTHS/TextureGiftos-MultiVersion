# As a mob with a skin, at it: hits whoever is right in front of it. Macro: {range,damage}
swing @s mainhand
tag @s add mobs.attacker
tag @e[tag=mobs.struck] remove mobs.struck
$execute rotated ~ 0 positioned ^ ^ ^1 run tag @e[type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion,distance=..$(range),limit=1,sort=nearest] add mobs.struck
$execute as @e[tag=mobs.struck,distance=..6] run damage @s $(damage) minecraft:mob_attack by @e[type=mannequin,tag=mobs.attacker,limit=1]
tag @s remove mobs.attacker
