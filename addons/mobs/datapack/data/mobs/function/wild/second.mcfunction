# Once a second
execute unless entity @e[type=mannequin,tag=mobs.countess] run bossbar set mobs:countess players
execute unless entity @e[type=mannequin,tag=mobs.colossus] run bossbar set mobs:colossus players
execute unless entity @e[type=mannequin,tag=mobs.antlered] run bossbar set mobs:antlered players
# What belongs to somebody who is gone
execute as @e[type=block_display,tag=mobs.cauldron] at @s unless entity @e[type=mannequin,tag=mobs.hag,distance=..40] run kill @s
kill @e[type=block_display,tag=mobs.totem]
execute as @e[type=item_display,tag=mobs.totem] at @s run function mobs:antlered/totem_second
execute as @e[type=bat,tag=mobs.minion] run scoreboard players remove @s mobs.time 1
kill @e[type=bat,tag=mobs.minion,scores={mobs.time=..0}]
execute as @e[type=block_display,tag=mobs.ice] at @s unless entity @e[type=mannequin,tag=mobs.frozen,distance=..2] run kill @s
# Players who cut trees near the Antlered One
execute if entity @e[type=mannequin,tag=mobs.antlered] as @a at @s run function mobs:antlered/count
# Crows that lost their swarm
execute as @e[type=item_display,tag=mobs.crow,tag=!mobs.crow_off] at @s unless entity @e[type=marker,tag=mobs.murder,distance=..24] run function mobs:antlered/crow_off
