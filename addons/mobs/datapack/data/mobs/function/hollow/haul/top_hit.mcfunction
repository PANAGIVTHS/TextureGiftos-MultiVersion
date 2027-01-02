# Whoever still stands there gets pulled over its shoulder, and falls
tag @s add mobs.attacker
playsound minecraft:entity.warden.attack_impact hostile @a ~ ~2 ~ 2 0.6
execute at @n[type=marker,tag=mobs.hole] rotated as @n[type=marker,tag=mobs.hole] positioned ^ ^2.5 ^1 as @a[gamemode=!creative,gamemode=!spectator,distance=..2.2] run tag @s add mobs.yanked
execute as @a[tag=mobs.yanked] run damage @s $HOLLOW_YANK minecraft:mob_attack by @e[type=mannequin,tag=mobs.attacker,limit=1]
execute at @n[type=marker,tag=mobs.hole] rotated as @n[type=marker,tag=mobs.hole] positioned ^ ^2.6 ^-1.6 if block ~ ~ ~ #mobs:open run tp @a[tag=mobs.yanked] ~ ~ ~
tag @s remove mobs.attacker
tag @a[tag=mobs.yanked] remove mobs.yanked
