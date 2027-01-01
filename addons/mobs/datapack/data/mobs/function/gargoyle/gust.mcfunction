# The wings throw you back
tag @s add mobs.locked
playsound minecraft:entity.breeze.wind_burst hostile @a ~ ~ ~ 1.3 0.7
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^2 run particle minecraft:gust ~ ~1 ~ 1 0.5 1 0 4
tag @s add mobs.attacker
execute as @e[distance=..6,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $GARGOYLE_GUST minecraft:mob_attack by @n[type=mannequin,tag=mobs.attacker]
tag @s remove mobs.attacker
execute as @a[gamemode=!creative,gamemode=!spectator,distance=..6] at @s facing entity @n[type=mannequin,tag=mobs.gargoyle] feet rotated ~180 0 run function mobs:more/blown
