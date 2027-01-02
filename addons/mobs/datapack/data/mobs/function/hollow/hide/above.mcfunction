# The ground above what it heard last, or near that. There has to be room for it, and something that it can dig in
execute unless entity @e[type=marker,tag=mobs.heard] run return 0
execute store result storage mobs: dig.y int 1 run data get entity @n[type=marker,tag=mobs.went] Pos[1]
execute unless entity @e[type=marker,tag=mobs.spot] at @n[type=marker,tag=mobs.heard] positioned ~ ~ ~ run function mobs:hollow/hide/above_at with storage mobs: dig
execute unless entity @e[type=marker,tag=mobs.spot] at @n[type=marker,tag=mobs.heard] positioned ~1 ~ ~ run function mobs:hollow/hide/above_at with storage mobs: dig
execute unless entity @e[type=marker,tag=mobs.spot] at @n[type=marker,tag=mobs.heard] positioned ~-1 ~ ~ run function mobs:hollow/hide/above_at with storage mobs: dig
execute unless entity @e[type=marker,tag=mobs.spot] at @n[type=marker,tag=mobs.heard] positioned ~ ~ ~1 run function mobs:hollow/hide/above_at with storage mobs: dig
execute unless entity @e[type=marker,tag=mobs.spot] at @n[type=marker,tag=mobs.heard] positioned ~ ~ ~-1 run function mobs:hollow/hide/above_at with storage mobs: dig
execute unless entity @e[type=marker,tag=mobs.spot] at @n[type=marker,tag=mobs.heard] positioned ~2 ~ ~1 run function mobs:hollow/hide/above_at with storage mobs: dig
execute unless entity @e[type=marker,tag=mobs.spot] at @n[type=marker,tag=mobs.heard] positioned ~-2 ~ ~1 run function mobs:hollow/hide/above_at with storage mobs: dig
execute unless entity @e[type=marker,tag=mobs.spot] at @n[type=marker,tag=mobs.heard] positioned ~1 ~ ~-2 run function mobs:hollow/hide/above_at with storage mobs: dig
execute unless entity @e[type=marker,tag=mobs.spot] at @n[type=marker,tag=mobs.heard] positioned ~-1 ~ ~-2 run function mobs:hollow/hide/above_at with storage mobs: dig
execute unless entity @e[type=marker,tag=mobs.spot] at @n[type=marker,tag=mobs.heard] positioned ~2 ~ ~-1 run function mobs:hollow/hide/above_at with storage mobs: dig
execute unless entity @e[type=marker,tag=mobs.spot] at @n[type=marker,tag=mobs.heard] positioned ~-2 ~ ~-1 run function mobs:hollow/hide/above_at with storage mobs: dig
