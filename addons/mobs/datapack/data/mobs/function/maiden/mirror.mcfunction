# The false ones are only mist: one blow, and they are gone
playsound minecraft:entity.illusioner.mirror_move hostile @a ~ ~ ~ 1.2 0.5
particle minecraft:white_smoke ~ ~1 ~ 0.5 0.8 0.5 0.05 60
function mobs:more/hop_away {far:6}
effect give @a[gamemode=!creative,gamemode=!spectator,distance=..14] darkness 2 0 true
execute positioned ~3 ~ ~1 if block ~ ~1 ~ #mobs:open unless block ~ ~-0.5 ~ #mobs:open run function mobs:maiden/false_one
execute positioned ~-3 ~ ~-1 if block ~ ~1 ~ #mobs:open unless block ~ ~-0.5 ~ #mobs:open run function mobs:maiden/false_one
