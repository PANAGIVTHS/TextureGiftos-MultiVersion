# Macro: {y}. From a little higher than where they went down
scoreboard players set #fall mobs.x 0
$execute positioned ~ $(y) ~ align xyz positioned ~0.5 ~5 ~0.5 run function mobs:hollow/hide/surface
