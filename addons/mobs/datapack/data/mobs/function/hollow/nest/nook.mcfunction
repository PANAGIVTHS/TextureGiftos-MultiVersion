# A place beside a tree, not far from its home. Never the same one for long
kill @e[type=marker,tag=mobs.spot]
execute store result storage mobs: nest.x int 1 run scoreboard players get @s mobs.home_x
execute store result storage mobs: nest.y int 1 run scoreboard players get @s mobs.home_y
execute store result storage mobs: nest.z int 1 run scoreboard players get @s mobs.home_z
scoreboard players set #tries mobs.x 24
function mobs:hollow/nest/around with storage mobs: nest
