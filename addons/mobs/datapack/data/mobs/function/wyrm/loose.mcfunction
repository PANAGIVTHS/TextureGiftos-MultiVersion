# Fire, wherever its head points
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^3 run particle minecraft:flame ~ ~2.4 ~ 0.38 0.3 0.38 0.03 10
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^5 run particle minecraft:flame ~ ~1.5 ~ 0.50 0.3 0.50 0.03 10
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^7 run particle minecraft:flame ~ ~0.8 ~ 0.62 0.3 0.62 0.03 10
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^9 run particle minecraft:flame ~ ~0.4 ~ 0.74 0.3 0.74 0.03 10
playsound minecraft:entity.blaze.shoot hostile @a ~ ~ ~ 1 0.5
tag @s add mobs.attacker
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^3.5 run execute as @e[distance=..1.6,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run function mobs:wyrm/scorch
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^6 run execute as @e[distance=..1.8,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run function mobs:wyrm/scorch
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^8.5 run execute as @e[distance=..2,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run function mobs:wyrm/scorch
tag @s remove mobs.attacker
execute if score #beat4 mobs.time matches 0..1 on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^7 unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"fire",life:80}
