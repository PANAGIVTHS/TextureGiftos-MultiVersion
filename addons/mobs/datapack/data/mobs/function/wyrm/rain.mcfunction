playsound minecraft:entity.blaze.shoot hostile @a ~ ~ ~ 1.6 0.4
particle minecraft:lava ~ ~5 ~ 0.6 0.4 0.6 0 14
execute at @p[gamemode=!creative,gamemode=!spectator,distance=..40] run function mobs:wyrm/drops
