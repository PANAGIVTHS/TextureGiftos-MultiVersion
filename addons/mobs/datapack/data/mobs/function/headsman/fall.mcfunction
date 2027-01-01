# Down comes the axe. Whoever is almost dead does not survive it
swing @s mainhand
tag @s add mobs.attacker
execute rotated ~ 0 positioned ^ ^ ^1.9 as @e[distance=..2.1,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run function mobs:headsman/blow
tag @s remove mobs.attacker
playsound minecraft:item.mace.smash_ground_heavy hostile @a ~ ~ ~ 1.2 0.7
execute rotated ~ 0 positioned ^ ^ ^1.9 run particle minecraft:block{block_state:"minecraft:coarse_dirt"} ~ ~0.1 ~ 0.8 0.1 0.8 0.1 70
