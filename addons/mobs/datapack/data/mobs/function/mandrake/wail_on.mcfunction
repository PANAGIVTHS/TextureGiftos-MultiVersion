particle minecraft:sonic_boom ~ ~0.9 ~ 0 0 0 0 1
particle minecraft:note ~ ~1.2 ~ 0.8 0.4 0.8 1 8
tag @s add mobs.attacker
execute as @e[distance=..5.5,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $MANDRAKE_WAIL minecraft:magic by @n[type=mannequin,tag=mobs.attacker]
tag @s remove mobs.attacker
effect give @a[gamemode=!creative,gamemode=!spectator,distance=..5.5] nausea 5 0 true
effect give @a[gamemode=!creative,gamemode=!spectator,distance=..5.5] slowness 2 1 true
