playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 0.9 1.3
particle minecraft:explosion ~ ~0.4 ~ 0.4 0.2 0.4 0 3
particle minecraft:smoke ~ ~0.4 ~ 0.5 0.3 0.5 0.05 20
execute as @e[distance=..2.8,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $KOBOLD_BOMB minecraft:mob_projectile by @n[type=mannequin,tag=mobs.kobold,distance=..64]
execute as @s[type=item_display] run kill @s
