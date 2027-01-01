# Whoever hears it comes closer
playsound minecraft:block.note_block.flute hostile @a ~ ~ ~ 1.2 1.1
playsound minecraft:entity.allay.ambient_with_item hostile @a ~ ~ ~ 0.8 0.8
particle minecraft:note ~ ~2.2 ~ 0.5 0.3 0.5 1 4
execute as @a[gamemode=!creative,gamemode=!spectator,distance=3.5..16] at @s facing entity @n[type=mannequin,tag=mobs.harpy] feet rotated ~ 0 if block ^ ^0.6 ^1 #mobs:open if block ^ ^1.6 ^1 #mobs:open run tp @s ^ ^0.1 ^0.7
effect give @a[gamemode=!creative,gamemode=!spectator,distance=..16] slowness 1 1 true
