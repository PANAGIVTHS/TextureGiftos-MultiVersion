# They come out of its sleeves
playsound minecraft:entity.parrot.imitate.phantom hostile @a ~ ~ ~ 1.5 0.6
playsound minecraft:entity.bat.takeoff hostile @a ~ ~ ~ 1.5 0.7
particle minecraft:squid_ink ~ ~2 ~ 0.5 0.5 0.5 0.15 30
execute at @p[gamemode=!creative,gamemode=!spectator,distance=..16] run particle minecraft:squid_ink ~ ~1.4 ~ 0.5 0.5 0.5 0.04 40
effect give @p[gamemode=!creative,gamemode=!spectator,distance=..16] blindness 3 0 true
damage @p[gamemode=!creative,gamemode=!spectator,distance=..16] $SCARECROW_CROWS minecraft:mob_attack by @s
