damage @s $PILGRIM_SMITE minecraft:mob_attack by @n[type=mannequin,tag=mobs.pilgrim,distance=..24]
data merge entity @s {Fire:60s}
effect give @s glowing 6 0 true
particle minecraft:flame ~ ~3 ~ 0.2 1.5 0.2 0.02 70
particle minecraft:lava ~ ~0.5 ~ 0.3 0.3 0.3 0 8
playsound minecraft:entity.blaze.shoot hostile @a ~ ~ ~ 1 0.7
