bossbar remove mobs:colossus
playsound minecraft:ui.toast.challenge_complete hostile @a ~ ~ ~ 1 0.7
execute as @e[type=item_display,tag=mobs.orbiting,distance=..64] run kill @s
execute as @e[type=mannequin,tag=mobs.of_colossus,distance=..64] at @s run damage @s 100 minecraft:generic
