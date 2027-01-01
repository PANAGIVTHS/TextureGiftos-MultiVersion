tag @s add mobs.attacker
execute as @e[distance=..3.4,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $ARMOR_SPIN minecraft:mob_attack by @n[type=mannequin,tag=mobs.attacker]
tag @s remove mobs.attacker
tag @s add mobs.locked
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1 0.9
particle minecraft:sweep_attack ~ ~1.2 ~ 1.4 0.1 1.4 0 5
