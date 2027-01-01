# A closed wooden door right ahead of it
execute store result score #grief mobs.x run gamerule mob_griefing
execute if score #grief mobs.x matches 0 run return 0
kill @e[type=marker,tag=mobs.door,distance=..8]
execute unless entity @e[type=marker,tag=mobs.door,distance=..8] on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^0.2 ^0.9 if block ~ ~ ~ #minecraft:wooden_doors[open=false] align xyz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~ {Tags:["mobs.door"]}
execute unless entity @e[type=marker,tag=mobs.door,distance=..8] on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^0.2 ^1.5 if block ~ ~ ~ #minecraft:wooden_doors[open=false] align xyz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~ {Tags:["mobs.door"]}
execute unless entity @e[type=marker,tag=mobs.door,distance=..8] on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^0.2 ^2.0 if block ~ ~ ~ #minecraft:wooden_doors[open=false] align xyz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~ {Tags:["mobs.door"]}
execute if entity @e[type=marker,tag=mobs.door,distance=..8] run function mobs:hollow/bash
