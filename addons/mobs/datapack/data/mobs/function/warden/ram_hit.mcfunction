function mobs:rig/strike {ahead:1.6,range:2.8,damage:$WARDEN_RAM}
playsound minecraft:entity.iron_golem.attack hostile @a ~ ~ ~ 2 0.5
execute as @e[tag=mobs.struck,distance=..12] at @s if entity @s[type=player] facing entity @n[type=mannequin,tag=mobs.warden] feet rotated ~180 0 run function mobs:more/blown
