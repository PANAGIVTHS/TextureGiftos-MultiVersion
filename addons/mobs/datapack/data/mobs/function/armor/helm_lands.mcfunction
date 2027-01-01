execute as @e[distance=..2,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $ARMOR_HELM minecraft:mob_projectile by @n[type=mannequin,tag=mobs.armor,distance=..64]
playsound minecraft:block.anvil.land hostile @a ~ ~ ~ 0.6 1.5
particle minecraft:soul_fire_flame ~ ~ ~ 0.3 0.3 0.3 0.08 25
kill @s
