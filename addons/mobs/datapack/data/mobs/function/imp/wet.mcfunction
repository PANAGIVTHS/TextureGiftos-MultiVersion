execute unless block ~ ~ ~ water unless block ~ ~1 ~ water unless predicate {condition:"entity_properties",type:"entity_properties",entity:"this",predicate:{location:{can_see_sky:true}}} run return 0
execute unless block ~ ~ ~ water unless block ~ ~1 ~ water unless predicate {condition:"weather_check",type:"weather_check",raining:true} run return 0
damage @s 2 minecraft:drown
scoreboard players set @s mobs.sig 1
particle minecraft:cloud ~ ~1 ~ 0.3 0.3 0.3 0.05 14
playsound minecraft:block.fire.extinguish hostile @a ~ ~ ~ 0.8 1.4
