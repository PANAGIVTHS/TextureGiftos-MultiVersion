scoreboard players set #fall mobs.x 0
execute positioned ~1 ~-1 ~ if block ~ ~ ~ #mobs:open run function mobs:hollow/hide/down {x:-1,z:0}
scoreboard players set #fall mobs.x 0
execute positioned ~-1 ~-1 ~ if block ~ ~ ~ #mobs:open run function mobs:hollow/hide/down {x:1,z:0}
scoreboard players set #fall mobs.x 0
execute positioned ~ ~-1 ~1 if block ~ ~ ~ #mobs:open run function mobs:hollow/hide/down {x:0,z:-1}
scoreboard players set #fall mobs.x 0
execute positioned ~ ~-1 ~-1 if block ~ ~ ~ #mobs:open run function mobs:hollow/hide/down {x:0,z:1}
execute as @e[type=marker,tag=mobs.foot] at @s run tag @s add mobs.far
execute at @n[type=mannequin,tag=mobs.hollow] run tag @n[type=marker,tag=mobs.foot] remove mobs.far
kill @e[type=marker,tag=mobs.far]
tag @e[type=marker,tag=mobs.foot] add mobs.spot
