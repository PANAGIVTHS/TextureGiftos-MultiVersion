# A wooden door right ahead of it, open or closed
execute store result score #grief mobs.x run gamerule mob_griefing
kill @e[type=marker,tag=mobs.door,distance=..8]
execute unless entity @e[type=marker,tag=mobs.door,distance=..8] if score #grief mobs.x matches 1 on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^0.2 ^0.9 if block ~ ~ ~ #minecraft:wooden_doors align xyz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~ {Tags:["mobs.door"]}
execute unless entity @e[type=marker,tag=mobs.door,distance=..8] if score #grief mobs.x matches 1 on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^0.2 ^1.5 if block ~ ~ ~ #minecraft:wooden_doors align xyz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~ {Tags:["mobs.door"]}
execute unless entity @e[type=marker,tag=mobs.door,distance=..8] if score #grief mobs.x matches 1 on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^0.2 ^2.0 if block ~ ~ ~ #minecraft:wooden_doors align xyz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~ {Tags:["mobs.door"]}
execute if entity @e[type=marker,tag=mobs.door,distance=..8] run return run function mobs:hollow/bash
# Or a doorway without a door, or a hole in a wall, like a window without its glass. It is standing in it, or that is ahead
execute if entity @s[tag=mobs.climbing] run return 0
execute if score @s mobs.squeezed matches 1.. run return run scoreboard players remove @s mobs.squeezed 1
# A gap of one block at the ground
execute unless entity @s[tag=mobs.climbing] on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^0.2 ^0.6 align xyz positioned ~0.5 ~ ~0.5 if function mobs:hollow/climb/gap on vehicle run function mobs:hollow/climb/in_gap
execute unless entity @s[tag=mobs.climbing] on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^0.2 ^1.3 align xyz positioned ~0.5 ~ ~0.5 if function mobs:hollow/climb/gap on vehicle run function mobs:hollow/climb/in_gap
# A doorway, or a hole in the wall
execute unless entity @s[tag=mobs.climbing] on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^0.2 ^0.6 align xyz positioned ~0.5 ~ ~0.5 if function mobs:hollow/climb/doorway on vehicle run function mobs:hollow/climb/door
execute unless entity @s[tag=mobs.climbing] on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^0.2 ^1.3 align xyz positioned ~0.5 ~ ~0.5 if function mobs:hollow/climb/doorway on vehicle run function mobs:hollow/climb/door
execute unless entity @s[tag=mobs.climbing] on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^1.2 ^0.6 align xyz positioned ~0.5 ~ ~0.5 if function mobs:hollow/climb/hole on vehicle run function mobs:hollow/climb/in_hole
execute unless entity @s[tag=mobs.climbing] on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^1.2 ^1.3 align xyz positioned ~0.5 ~ ~0.5 if function mobs:hollow/climb/hole on vehicle run function mobs:hollow/climb/in_hole
