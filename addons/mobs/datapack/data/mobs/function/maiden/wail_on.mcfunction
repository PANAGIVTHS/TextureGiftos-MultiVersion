particle minecraft:sonic_boom ~ ~1.8 ~ 0 0 0 0 1
particle minecraft:soul ~ ~1.5 ~ 1.5 0.6 1.5 0.12 25
tag @s add mobs.attacker
execute as @a[gamemode=!creative,gamemode=!spectator,distance=..8] run damage @s $MAIDEN_WAIL minecraft:magic by @n[type=mannequin,tag=mobs.attacker]
tag @s remove mobs.attacker
effect give @a[gamemode=!creative,gamemode=!spectator,distance=..8] darkness 4 0 true
effect give @a[gamemode=!creative,gamemode=!spectator,distance=..8] slowness 3 1 true
