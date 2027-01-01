execute store result bossbar mobs:antlered value run data get entity @s Health
execute if entity @s[tag=mobs.charging] run function mobs:antlered/rushing
execute if entity @s[tag=mobs.angry] if score #beat4 mobs.time matches 0 run bossbar set mobs:antlered players @a[distance=..48]
execute if entity @s[tag=mobs.broken] if score #beat4 mobs.time matches 0 run particle minecraft:falling_dust{block_state:"minecraft:redstone_block"} ~ ~2.4 ~ 0.5 0.6 0.5 0 3
execute if score #beat20 mobs.time matches 0 run particle minecraft:spore_blossom_air ~ ~2 ~ 1.5 1 1.5 0 6
