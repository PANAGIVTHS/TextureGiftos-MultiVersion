execute as @e[distance=..3,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $COLOSSUS_SKULL minecraft:mob_projectile by @n[type=mannequin,tag=mobs.colossus,distance=..64]
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 1 0.8
particle minecraft:explosion ~ ~0.3 ~ 0.4 0.2 0.4 0 3
particle minecraft:witch ~ ~0.5 ~ 1 0.5 1 0 50
effect give @e[distance=..3,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] wither 3 0
particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~ ~ 0.6 0.4 0.6 0.1 80
kill @s
