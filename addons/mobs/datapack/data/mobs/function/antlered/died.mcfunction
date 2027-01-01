bossbar remove mobs:antlered
playsound minecraft:ui.toast.challenge_complete hostile @a ~ ~ ~ 1 0.7
kill @e[type=block_display,tag=mobs.totem,distance=..64]
kill @e[type=interaction,tag=mobs.totem_touch,distance=..64]
kill @e[type=marker,tag=mobs.murder]
execute if block ~ ~ ~ #mobs:open if block ~ ~-1 ~ #minecraft:dirt run setblock ~ ~ ~ oak_sapling
