# Beside it, on the ground
scoreboard players set #fall mobs.x 0
execute positioned ~1 ~ ~ if block ~ ~ ~ #mobs:open run return run function mobs:hollow/floor {most:4}
execute positioned ~-1 ~ ~ if block ~ ~ ~ #mobs:open run return run function mobs:hollow/floor {most:4}
execute positioned ~ ~ ~1 if block ~ ~ ~ #mobs:open run return run function mobs:hollow/floor {most:4}
execute positioned ~ ~ ~-1 if block ~ ~ ~ #mobs:open run return run function mobs:hollow/floor {most:4}
