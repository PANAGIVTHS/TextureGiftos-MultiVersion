# It knocked, and nobody came. So the door opens by itself, and it is not there any more
execute store result score #grief mobs.x run gamerule mob_griefing
execute if score #grief mobs.x matches 0 run return 0
kill @e[type=marker,tag=mobs.door,distance=..8]
execute unless entity @e[type=marker,tag=mobs.door,distance=..8] align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #minecraft:wooden_doors[open=false,half=lower] run summon marker ~ ~ ~ {Tags:["mobs.door"]}
execute unless entity @e[type=marker,tag=mobs.door,distance=..8] align xyz positioned ~1.5 ~ ~0.5 if block ~ ~ ~ #minecraft:wooden_doors[open=false,half=lower] run summon marker ~ ~ ~ {Tags:["mobs.door"]}
execute unless entity @e[type=marker,tag=mobs.door,distance=..8] align xyz positioned ~-0.5 ~ ~0.5 if block ~ ~ ~ #minecraft:wooden_doors[open=false,half=lower] run summon marker ~ ~ ~ {Tags:["mobs.door"]}
execute unless entity @e[type=marker,tag=mobs.door,distance=..8] align xyz positioned ~0.5 ~ ~1.5 if block ~ ~ ~ #minecraft:wooden_doors[open=false,half=lower] run summon marker ~ ~ ~ {Tags:["mobs.door"]}
execute unless entity @e[type=marker,tag=mobs.door,distance=..8] align xyz positioned ~0.5 ~ ~-0.5 if block ~ ~ ~ #minecraft:wooden_doors[open=false,half=lower] run summon marker ~ ~ ~ {Tags:["mobs.door"]}
execute unless entity @e[type=marker,tag=mobs.door,distance=..8] align xyz positioned ~2.5 ~ ~0.5 if block ~ ~ ~ #minecraft:wooden_doors[open=false,half=lower] run summon marker ~ ~ ~ {Tags:["mobs.door"]}
execute unless entity @e[type=marker,tag=mobs.door,distance=..8] align xyz positioned ~-1.5 ~ ~0.5 if block ~ ~ ~ #minecraft:wooden_doors[open=false,half=lower] run summon marker ~ ~ ~ {Tags:["mobs.door"]}
execute unless entity @e[type=marker,tag=mobs.door,distance=..8] align xyz positioned ~0.5 ~ ~2.5 if block ~ ~ ~ #minecraft:wooden_doors[open=false,half=lower] run summon marker ~ ~ ~ {Tags:["mobs.door"]}
execute unless entity @e[type=marker,tag=mobs.door,distance=..8] align xyz positioned ~0.5 ~ ~-1.5 if block ~ ~ ~ #minecraft:wooden_doors[open=false,half=lower] run summon marker ~ ~ ~ {Tags:["mobs.door"]}
execute unless entity @e[type=marker,tag=mobs.door,distance=..8] align xyz positioned ~1.5 ~ ~1.5 if block ~ ~ ~ #minecraft:wooden_doors[open=false,half=lower] run summon marker ~ ~ ~ {Tags:["mobs.door"]}
execute unless entity @e[type=marker,tag=mobs.door,distance=..8] align xyz positioned ~-0.5 ~ ~1.5 if block ~ ~ ~ #minecraft:wooden_doors[open=false,half=lower] run summon marker ~ ~ ~ {Tags:["mobs.door"]}
execute unless entity @e[type=marker,tag=mobs.door,distance=..8] align xyz positioned ~1.5 ~ ~-0.5 if block ~ ~ ~ #minecraft:wooden_doors[open=false,half=lower] run summon marker ~ ~ ~ {Tags:["mobs.door"]}
execute unless entity @e[type=marker,tag=mobs.door,distance=..8] align xyz positioned ~-0.5 ~ ~-0.5 if block ~ ~ ~ #minecraft:wooden_doors[open=false,half=lower] run summon marker ~ ~ ~ {Tags:["mobs.door"]}
execute unless entity @e[type=marker,tag=mobs.door,distance=..8] run return 0
data modify storage phantom:ctx door.open set value "true"
execute at @e[type=marker,tag=mobs.door,distance=..8,limit=1] run function phantom:internal/door/turn
execute at @e[type=marker,tag=mobs.door,distance=..8,limit=1] run playsound minecraft:block.wooden_door.open hostile @a ~ ~ ~ 1.6 0.5
# It stands a few steps back, and looks in
scoreboard players set @s mobs.near 9
kill @e[type=marker,tag=mobs.spot]
execute facing entity @n[type=marker,tag=mobs.door,distance=..8] feet rotated ~180 0 positioned ^ ^ ^7 run function mobs:hollow/door_yard {else:"function mobs:hollow/door_yard_near"}
kill @e[type=marker,tag=mobs.door,distance=..8]
