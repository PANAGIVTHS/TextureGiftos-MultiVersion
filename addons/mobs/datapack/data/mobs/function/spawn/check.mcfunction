# As the place, at it: good enough?
execute if entity @a[distance=..22] run return 0
# Arenas and camps belong to those who live there
execute if entity @e[type=marker,tag=mobs.site,distance=..40] run return 0
execute unless block ~ ~ ~ #mobs:open run return 0
execute unless block ~ ~1 ~ #mobs:open run return 0
execute unless block ~ ~2 ~ #mobs:open run return 0
execute if block ~ ~ ~ water run return 0
execute if block ~ ~ ~ lava run return 0
execute if block ~ ~-1 ~ #mobs:open run return 0
execute if block ~ ~-1 ~ #minecraft:leaves run return 0
# Your light keeps them away, as it does with other monsters
execute if predicate {condition:"location_check",type:"location_check",predicate:{light:{light:{min:8}}}} unless predicate {condition:"location_check",type:"location_check",predicate:{can_see_sky:true}} run return 0
execute if score #day mobs.time matches 0 if predicate {condition:"location_check",type:"location_check",predicate:{light:{light:{min:8}}}} run return 0
tag @e[type=mannequin,tag=mobs.mob,distance=..12] add mobs.before
function mobs:spawn/where
tag @e[type=mannequin,tag=mobs.mob,tag=!mobs.before,distance=..12] add mobs.natural
tag @e[type=mannequin,tag=mobs.before] remove mobs.before
