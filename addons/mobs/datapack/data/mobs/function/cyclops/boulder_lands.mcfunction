execute as @e[distance=..2.7,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $CYCLOPS_ROCK minecraft:mob_projectile by @n[type=mannequin,tag=mobs.cyclops,distance=..64]
playsound minecraft:block.stone.break hostile @a ~ ~ ~ 2 0.5
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 0.6 1.1
particle minecraft:block{block_state:"minecraft:stone"} ~ ~ ~ 0.6 0.6 0.6 0.1 90
particle minecraft:poof ~ ~ ~ 0.5 0.5 0.5 0.08 12
kill @s
