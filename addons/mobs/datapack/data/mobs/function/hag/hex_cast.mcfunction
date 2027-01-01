# You are a toad now. Small, weak, but you jump well
playsound minecraft:entity.evoker.cast_spell hostile @a ~ ~ ~ 1.4 0.8
execute as @p[gamemode=!creative,gamemode=!spectator,distance=..18] at @s run function mobs:hag/hexed
