# It hits whatever is near, and that can be anything
tag @s add mobs.attacker
execute as @e[distance=..3.6,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $CYCLOPS_SWIPE minecraft:mob_attack by @n[type=mannequin,tag=mobs.attacker]
tag @s remove mobs.attacker
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1.3 0.5
