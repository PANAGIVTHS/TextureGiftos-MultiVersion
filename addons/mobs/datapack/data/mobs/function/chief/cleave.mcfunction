swing @s mainhand
tag @s add mobs.attacker
execute rotated ~ 0 positioned ^ ^ ^1.8 as @e[distance=..2.2,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $CHIEF_CLEAVE minecraft:mob_attack by @n[type=mannequin,tag=mobs.attacker]
tag @s remove mobs.attacker
playsound minecraft:item.mace.smash_ground hostile @a ~ ~ ~ 1 0.8
playsound minecraft:item.axe.strip hostile @a ~ ~ ~ 1 0.5
execute rotated ~ 0 positioned ^ ^ ^1.8 run particle minecraft:block{block_state:"minecraft:coarse_dirt"} ~ ~0.1 ~ 0.8 0.1 0.8 0.1 60
execute rotated ~ 0 positioned ^ ^ ^1.8 run particle minecraft:sweep_attack ~ ~0.8 ~ 0.5 0.3 0.5 0 3
