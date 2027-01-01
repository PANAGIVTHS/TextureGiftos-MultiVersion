# Her wings push everyone away
tag @s add mobs.locked
playsound minecraft:entity.breeze.wind_burst hostile @a ~ ~ ~ 1.5 0.6
playsound minecraft:entity.ender_dragon.flap hostile @a ~ ~ ~ 1.3 0.8
particle minecraft:gust ~ ~1 ~ 1.5 0.5 1.5 0 5
tag @s add mobs.attacker
execute as @e[distance=..5.5,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $COUNTESS_GUST minecraft:mob_attack by @n[type=mannequin,tag=mobs.attacker]
tag @s remove mobs.attacker
execute as @a[gamemode=!creative,gamemode=!spectator,distance=..5.5] at @s facing entity @n[type=mannequin,tag=mobs.countess,distance=..64] feet rotated ~180 0 run function mobs:more/blown
