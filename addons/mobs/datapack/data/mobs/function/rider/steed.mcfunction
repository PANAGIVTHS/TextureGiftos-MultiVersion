# A horse of his riders, once a second: without its rider it is gone
execute on passengers if entity @s[tag=mobs.horseman] run return 0
execute if entity @e[type=skeleton,tag=mobs.horseman,distance=..3] run return 0
particle minecraft:poof ~ ~0.8 ~ 0.5 0.5 0.5 0.04 20
particle minecraft:soul ~ ~0.8 ~ 0.4 0.5 0.4 0.05 10
playsound minecraft:entity.skeleton_horse.death hostile @a ~ ~ ~ 1 0.8
kill @s
