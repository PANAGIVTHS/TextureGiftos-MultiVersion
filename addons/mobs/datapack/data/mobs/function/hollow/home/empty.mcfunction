# Macro: {pos}. Is nobody at home, but not far away either, and nobody can see the place?
tag @s remove mobs.house_empty
$execute positioned $(pos) if loaded ~ ~ ~ if block ~ ~ ~ #mobs:open if function mobs:hollow/roof unless entity @a[distance=..18,gamemode=!spectator] if entity @a[gamemode=!creative,gamemode=!spectator,distance=..60] run tag @s add mobs.house_empty
