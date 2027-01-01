# Whoever it shines on is weak, and the dead come faster
playsound minecraft:block.beacon.ambient hostile @a ~ ~ ~ 2 0.8
execute as @a[gamemode=!creative,gamemode=!spectator,distance=..16] at @s run function mobs:warden/lit
effect give @e[type=mannequin,tag=mobs.ghoul,distance=..32] speed 4 1 true
