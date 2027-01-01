# The sun weakens her: that is when you can hurt her
execute unless score #day mobs.time matches 1 run return run function mobs:countess/shade
execute unless predicate {condition:"entity_properties",type:"entity_properties",entity:"this",predicate:{location:{can_see_sky:true}}} run return run function mobs:countess/shade
execute if predicate {condition:"weather_check",type:"weather_check",raining:true} run return run function mobs:countess/shade
tag @s add mobs.sunlit
attribute @s armor base set 0
particle minecraft:smoke ~ ~1.4 ~ 0.3 0.6 0.3 0.02 8
