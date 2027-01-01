# As a mob, at it: hits everyone around it who stands on the ground. Macro: {range,damage}
tag @s add mobs.locked
tag @s add mobs.attacker
$execute as @e[distance=..$(range),type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] at @s unless block ~ ~-0.3 ~ #minecraft:air run damage @s $(damage) minecraft:mob_attack by @e[type=mannequin,tag=mobs.attacker,limit=1]
tag @s remove mobs.attacker
