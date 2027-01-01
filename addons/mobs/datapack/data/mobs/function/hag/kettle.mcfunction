# Her cauldron, if it is not there yet
execute if entity @e[type=block_display,tag=mobs.cauldron,distance=..24] run return 0
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 run function mobs:hag/put_kettle
