# His voice throws you back
playsound minecraft:entity.warden.sonic_boom hostile @a ~ ~ ~ 1 1.3
playsound minecraft:entity.breeze.wind_burst hostile @a ~ ~ ~ 1.5 0.6
execute rotated ~ 0 run particle minecraft:snowflake ^ ^1.5 ^2 0.3 0.2 0.3 0.05 14
execute rotated ~ 0 run particle minecraft:gust ^ ^1.5 ^3 0.44999999999999996 0.30000000000000004 0.44999999999999996 0.05 1
execute rotated ~ 0 run particle minecraft:snowflake ^ ^1.5 ^4 0.6 0.4 0.6 0.05 14
execute rotated ~ 0 run particle minecraft:snowflake ^ ^1.5 ^5 0.75 0.5 0.75 0.05 14
execute rotated ~ 0 run particle minecraft:gust ^ ^1.5 ^6 0.8999999999999999 0.6000000000000001 0.8999999999999999 0.05 1
execute rotated ~ 0 run particle minecraft:snowflake ^ ^1.5 ^7 1.05 0.7000000000000001 1.05 0.05 14
tag @s add mobs.attacker
execute rotated ~ 0 positioned ^ ^ ^4 as @e[distance=..4,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $DRAUGR_SHOUT minecraft:magic by @n[type=mannequin,tag=mobs.attacker]
tag @s remove mobs.attacker
execute rotated ~ 0 positioned ^ ^ ^4 as @a[gamemode=!creative,gamemode=!spectator,distance=..4] at @s facing entity @n[type=mannequin,tag=mobs.draugr] feet rotated ~180 0 run function mobs:more/blown
execute rotated ~ 0 positioned ^ ^ ^4 run effect give @a[gamemode=!creative,gamemode=!spectator,distance=..4] slowness 3 1
