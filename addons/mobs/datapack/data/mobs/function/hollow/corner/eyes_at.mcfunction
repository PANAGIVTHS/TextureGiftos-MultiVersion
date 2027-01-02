execute if entity @s[tag=mobs.on_left] positioned ^0.8 ^2 ^0.45 as @a[distance=..64,gamemode=!spectator] run function mobs:hollow/eyes
execute if entity @s[tag=!mobs.on_left] positioned ^-0.8 ^2 ^0.45 as @a[distance=..64,gamemode=!spectator] run function mobs:hollow/eyes
