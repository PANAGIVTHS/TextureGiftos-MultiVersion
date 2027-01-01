playsound minecraft:entity.firework_rocket.blast hostile @a ~ ~ ~ 1.2 0.7
playsound minecraft:block.beacon.power_select hostile @a ~ ~ ~ 1 1.6
particle minecraft:flash{color:[0.5,0.95,1.0,1.0]} ~ ~1.2 ~ 0 0 0 0 1
particle minecraft:end_rod ~ ~1.2 ~ 0.3 0.3 0.3 0.25 50
tag @s add mobs.attacker
execute as @e[distance=..4.5,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $WISP_FLARE minecraft:magic by @n[type=mannequin,tag=mobs.attacker]
tag @s remove mobs.attacker
effect give @a[gamemode=!creative,gamemode=!spectator,distance=..6] blindness 2 0 true
