# It heals as long as this stands
execute if entity @e[type=interaction,tag=mobs.totem_touch,distance=..48] run return 0
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1.8 run function mobs:antlered/totem_down
