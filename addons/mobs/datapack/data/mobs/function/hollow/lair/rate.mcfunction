# How good is this place? Leaves above, trunks beside it, no light, no people
scoreboard players set #good mobs.x 1
execute positioned ~ ~4 ~ if function mobs:hollow/lair/leaves run scoreboard players add #good mobs.x 4
execute if block ~2 ~1 ~ #minecraft:logs run scoreboard players add #good mobs.x 2
execute if block ~-2 ~1 ~ #minecraft:logs run scoreboard players add #good mobs.x 2
execute if block ~ ~1 ~2 #minecraft:logs run scoreboard players add #good mobs.x 2
execute if block ~ ~1 ~-2 #minecraft:logs run scoreboard players add #good mobs.x 2
execute if biome ~ ~ ~ #minecraft:is_forest run scoreboard players add #good mobs.x 1
execute if predicate {condition:"location_check",type:"location_check",predicate:{light:{light:{max:9}}}} run scoreboard players add #good mobs.x 2
execute if predicate {condition:"location_check",type:"location_check",predicate:{light:{light:{max:4}}}} run scoreboard players add #good mobs.x 2
execute if entity @a[gamemode=!spectator,distance=..14] run scoreboard players remove #good mobs.x 6
execute if score #good mobs.x <= #best mobs.x run return 0
scoreboard players operation #best mobs.x = #good mobs.x
kill @e[type=marker,tag=mobs.lair]
summon marker ~ ~ ~ {Tags:["mobs.lair"]}
