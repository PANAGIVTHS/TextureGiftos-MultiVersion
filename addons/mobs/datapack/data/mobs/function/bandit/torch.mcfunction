# Hits with the torch in its other hand
swing @s offhand
execute rotated ~ 0 positioned ^ ^ ^1 as @n[distance=..2.4,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run function mobs:bandit/burn
playsound minecraft:item.flintandsteel.use hostile @a ~ ~ ~ 1 0.8
particle minecraft:flame ^ ^1.2 ^1.2 0.2 0.2 0.2 0.05 15
