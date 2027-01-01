# Look away, or she pulls you to her
tag @s add mobs.locked
playsound minecraft:entity.illusioner.cast_spell hostile @a ~ ~ ~ 1.3 0.7
execute as @p[gamemode=!creative,gamemode=!spectator,distance=..18] run scoreboard players set @s mobs.charmed 44
