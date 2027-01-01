# As it. Out of all windows of their house, the nearest one that it did not use lately
execute at @a[tag=mobs.prey,limit=1] align xyz positioned ~0.5 ~ ~0.5 run function mobs:hollow/window/scan
# Where it has been is in its memory (a list called windows). The script puts a marker with mobs.been on each
execute as @e[type=marker,tag=mobs.spot] at @s if entity @e[type=marker,tag=mobs.been,distance=..1.5] run tag @s add mobs.old
execute if entity @e[type=marker,tag=mobs.spot,tag=!mobs.old] run kill @e[type=marker,tag=mobs.spot,tag=mobs.old]
# Not where a trapdoor or a fence would be in its way
execute unless entity @e[type=marker,tag=mobs.spot] run return 0
execute if predicate {condition:"random_chance",type:"random_chance",chance:0.65} run tag @n[type=marker,tag=mobs.spot] add mobs.best
execute unless entity @e[type=marker,tag=mobs.best] run tag @e[type=marker,tag=mobs.spot,limit=1,sort=random] add mobs.best
kill @e[type=marker,tag=mobs.spot,tag=!mobs.best]
tag @s add mobs.at_window
tag @s remove mobs.high
execute if entity @e[type=marker,tag=mobs.best,scores={mobs.x=2..3}] run tag @s add mobs.high
# Upstairs: it climbs
execute if entity @e[type=marker,tag=mobs.best,scores={mobs.x=4..}] run tag @s add mobs.climbs
execute store result score @s mobs.lift run scoreboard players get @e[type=marker,tag=mobs.best,limit=1] mobs.x
scoreboard players remove @s mobs.lift 3
return 1
