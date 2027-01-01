tag @s add mobs.locked
tag @s add mobs.attacker
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 1.4 0.5
playsound minecraft:block.stone.break hostile @a ~ ~ ~ 2 0.5
particle minecraft:block{block_state:"minecraft:stone"} ~ ~0.2 ~ 2.8 0.1 2.8 0.3 180
particle minecraft:explosion ~ ~0.3 ~ 2 0 2 0 6
# Jump, and it does not hurt
execute as @e[distance=..6,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] at @s unless block ~ ~-0.3 ~ #minecraft:air run damage @s $GOLEM_QUAKE minecraft:mob_attack by @e[type=mannequin,tag=mobs.attacker,limit=1]
tag @s remove mobs.attacker
