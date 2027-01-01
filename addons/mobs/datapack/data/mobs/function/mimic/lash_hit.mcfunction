# The tongue reaches far, and pulls them in
tag @s add mobs.locked
tag @s add mobs.attacker
playsound minecraft:entity.frog.tongue hostile @a ~ ~ ~ 2 0.6
tag @e[tag=mobs.struck] remove mobs.struck
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1.6 run tag @e[distance=..1.2,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] add mobs.struck
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^3.2 run tag @e[distance=..1.3,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] add mobs.struck
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^4.6 run tag @e[distance=..1.3,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] add mobs.struck
execute as @e[tag=mobs.struck,distance=..8] run damage @s $MIMIC_LASH minecraft:mob_attack by @e[type=mannequin,tag=mobs.attacker,limit=1]
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^0.1 ^1.3 run tp @e[tag=mobs.struck,distance=..8] ~ ~ ~
tag @s remove mobs.attacker
