# The same for the day
execute if score #land mobs.x matches 1 if biome ~ ~ ~ #minecraft:is_forest run return run function mobs:spawn/in/day_forest
execute if score #land mobs.x matches 1 if biome ~ ~ ~ #minecraft:is_taiga run return run function mobs:spawn/in/day_forest
execute if score #land mobs.x matches 1 if biome ~ ~ ~ plains run return run function mobs:spawn/in/day_field
execute if score #land mobs.x matches 1 if biome ~ ~ ~ sunflower_plains run return run function mobs:spawn/in/day_field
execute if score #land mobs.x matches 1 if biome ~ ~ ~ meadow run return run function mobs:spawn/in/day_field
function mobs:spawn/in/day
