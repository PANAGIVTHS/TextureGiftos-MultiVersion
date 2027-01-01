# Where the club lands
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 0.7 0.7
playsound minecraft:block.stone.break hostile @a ~ ~ ~ 1.5 0.5
execute if block ~ ~-1 ~ #minecraft:air run particle minecraft:block{block_state:"minecraft:stone"} ~ ~0.2 ~ 1.1 0.1 1.1 0.3 60
execute unless block ~ ~-1 ~ #minecraft:air run particle minecraft:block{block_state:"minecraft:dirt"} ~ ~0.2 ~ 1.1 0.1 1.1 0.3 60
particle minecraft:poof ~ ~0.2 ~ 0.9 0.1 0.9 0.08 18
execute as @e[distance=..2.7,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver] run damage @s $TROLL_SMASH minecraft:mob_attack by @e[type=mannequin,tag=mobs.attacker,limit=1]
