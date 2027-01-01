# As a mob, at it. Macro: {ahead,range,damage}. Hits whoever is around a place ahead of its model, which stops turning
tag @s add mobs.locked
tag @s add mobs.attacker
tag @e[tag=mobs.struck] remove mobs.struck
$execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^$(ahead) run tag @e[distance=..$(range),type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] add mobs.struck
$execute as @e[tag=mobs.struck,distance=..16] run damage @s $(damage) minecraft:mob_attack by @e[type=mannequin,tag=mobs.attacker,limit=1]
tag @s remove mobs.attacker
