# As it, once a second
execute unless entity @e[type=mannequin,tag=mobs.antlered,distance=..56] run return run function mobs:antlered/totem_gone
execute as @e[type=mannequin,tag=mobs.antlered,distance=..56] run function mobs:more/heal {by:2,to:80}
particle minecraft:happy_villager ~ ~1.6 ~ 0.6 0.9 0.6 0 8
particle minecraft:firefly ~ ~1.8 ~ 1 0.8 1 0 3
playsound minecraft:block.beacon.ambient hostile @a ~ ~ ~ 0.7 0.6
# What it gives flies over to him
execute facing entity @n[type=mannequin,tag=mobs.antlered] eyes run function mobs:antlered/totem_line
execute at @n[type=mannequin,tag=mobs.antlered] run particle minecraft:happy_villager ~ ~2 ~ 0.5 0.8 0.5 0 6
