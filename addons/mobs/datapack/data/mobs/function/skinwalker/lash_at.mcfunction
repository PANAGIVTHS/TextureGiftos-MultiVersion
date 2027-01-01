# As who it is aimed at, at its mouth. Only if nothing is in the way, and it looks there
execute unless entity @e[type=mannequin,tag=mobs.attacker,distance=..3] run return 0
execute facing entity @s eyes positioned as @e[type=mannequin,tag=mobs.attacker,limit=1] positioned ^ ^ ^1 rotated as @e[type=mannequin,tag=mobs.attacker,limit=1] rotated ~ 0 positioned ^ ^ ^1 if entity @e[type=mannequin,tag=mobs.attacker,distance=..1.4] run return 0
scoreboard players set #ray mobs.x 14
execute facing entity @s eyes run function mobs:skinwalker/ray
execute if score #eye mobs.x matches 1 run tag @s add mobs.struck
