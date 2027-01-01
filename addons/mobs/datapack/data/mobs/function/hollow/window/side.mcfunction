# Macro: {x,z}. Which of the two sides has no roof?
$execute positioned ~$(x) ~ ~$(z) store result score #one mobs.x run function mobs:hollow/roof
$execute positioned ~-$(x) ~ ~-$(z) store result score #two mobs.x run function mobs:hollow/roof
execute if score #one mobs.x = #two mobs.x run return 0
summon marker ~ ~ ~ {Tags:["mobs.pane","mobs.by_window"]}
scoreboard players set #fall mobs.x 0
$execute if score #one mobs.x matches 0 positioned ~$(x) ~ ~$(z) run function mobs:hollow/floor {most:9}
$execute if score #two mobs.x matches 0 positioned ~-$(x) ~ ~-$(z) run function mobs:hollow/floor {most:9}
# Close to the glass
execute as @n[type=marker,tag=mobs.spot,tag=!mobs.by_window,distance=..10] run function mobs:hollow/window/spot
