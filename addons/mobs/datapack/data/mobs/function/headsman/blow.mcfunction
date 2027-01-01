execute store result score #health mobs.x run data get entity @s Health
execute if score #health mobs.x matches ..8 run playsound minecraft:block.anvil.land hostile @a ~ ~ ~ 1 0.5
execute if score #health mobs.x matches ..8 run return run damage @s $HEADSMAN_FINISH minecraft:mob_attack by @n[type=mannequin,tag=mobs.attacker]
damage @s $HEADSMAN_CLEAVE minecraft:mob_attack by @n[type=mannequin,tag=mobs.attacker]
