# Shovel under your feet, and up you go
swing @s mainhand
playsound minecraft:item.shovel.flatten hostile @a ~ ~ ~ 1 0.6
execute rotated ~ 0 positioned ^ ^ ^1.2 as @n[distance=..2.2,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] at @s run function mobs:digger/flipped
