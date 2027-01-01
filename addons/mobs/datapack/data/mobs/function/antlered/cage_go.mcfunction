# A ring of roots around you that closes. There is a gap behind you
tag @s add mobs.locked
playsound minecraft:block.mangrove_roots.break hostile @a ~ ~ ~ 1.5 0.5
execute at @p[gamemode=!creative,gamemode=!spectator,distance=..24] rotated ~ 0 run function mobs:antlered/cage
