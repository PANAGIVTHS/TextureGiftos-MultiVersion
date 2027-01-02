# As the swarm, at it
scoreboard players remove @s mobs.time 1
execute if score @s mobs.time matches ..0 run function mobs:antlered/crows_off
execute if score @s mobs.time matches ..0 run return run kill @s
execute facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..40] eyes run tp @s ^ ^ ^0.24
rotate @s ~15 0
execute at @s as @e[type=item_display,tag=mobs.crow,tag=!mobs.crow_off,distance=..12] run function mobs:antlered/crows_fly
particle minecraft:dust{color:[0.05,0.05,0.08],scale:0.9} ~ ~ ~ 0.9 0.6 0.9 0 1
execute if score #beat20 mobs.time matches 0 run playsound minecraft:entity.parrot.imitate.phantom hostile @a ~ ~ ~ 0.8 0.7
# They do not fly into houses
execute as @p[gamemode=!creative,gamemode=!spectator,distance=..3] at @s unless predicate {condition:"entity_properties",type:"entity_properties",entity:"this",predicate:{location:{can_see_sky:true}}} run return run scoreboard players remove @n[type=marker,tag=mobs.murder] mobs.time 3
execute if score #beat20 mobs.time matches 0 as @e[distance=..1.9,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $ANTLERED_CROWS minecraft:mob_attack by @n[type=mannequin,tag=mobs.antlered,distance=..64]
