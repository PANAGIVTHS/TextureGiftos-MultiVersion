# Which kind of place is this? Half of the time the land decides, otherwise the time of day
execute if dimension minecraft:the_nether run return run function mobs:spawn/in/nether
execute unless dimension minecraft:overworld run return 0
execute unless predicate {condition:"location_check",type:"location_check",predicate:{can_see_sky:true}} if score #top mobs.x matches ..62 run return run function mobs:spawn/in/cave
execute store result score #land mobs.x run random value 0..1
execute if score #day mobs.time matches 1 run return run function mobs:spawn/by_day
execute if score #land mobs.x matches 1 if biome ~ ~ ~ #minecraft:is_forest run return run function mobs:spawn/in/forest
execute if score #land mobs.x matches 1 if biome ~ ~ ~ swamp run return run function mobs:spawn/in/swamp
execute if score #land mobs.x matches 1 if biome ~ ~ ~ mangrove_swamp run return run function mobs:spawn/in/swamp
execute if score #land mobs.x matches 1 if biome ~ ~ ~ #minecraft:is_taiga run return run function mobs:spawn/in/cold
execute if score #land mobs.x matches 1 if biome ~ ~ ~ snowy_plains run return run function mobs:spawn/in/cold
execute if score #land mobs.x matches 1 if biome ~ ~ ~ #minecraft:is_mountain run return run function mobs:spawn/in/mountain
execute if score #land mobs.x matches 1 if biome ~ ~ ~ #minecraft:is_hill run return run function mobs:spawn/in/mountain
execute if score #land mobs.x matches 1 if biome ~ ~ ~ desert run return run function mobs:spawn/in/desert
execute if score #land mobs.x matches 1 if biome ~ ~ ~ #minecraft:is_badlands run return run function mobs:spawn/in/desert
execute if score #land mobs.x matches 1 if biome ~ ~ ~ #minecraft:is_savanna run return run function mobs:spawn/in/desert
execute if score #land mobs.x matches 1 if biome ~ ~ ~ #minecraft:is_jungle run return run function mobs:spawn/in/forest
execute if score #land mobs.x matches 1 if biome ~ ~ ~ plains run return run function mobs:spawn/in/field
execute if score #land mobs.x matches 1 if biome ~ ~ ~ sunflower_plains run return run function mobs:spawn/in/field
execute if score #land mobs.x matches 1 if biome ~ ~ ~ meadow run return run function mobs:spawn/in/field
function mobs:spawn/in/night
