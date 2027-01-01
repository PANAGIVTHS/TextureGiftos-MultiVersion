# As one of them, at it. It stamps for a second, and then it runs
scoreboard players remove @s mobs.time 1
execute if score @s mobs.time matches ..0 run return run function mobs:rider/ghost_gone
particle minecraft:soul_fire_flame ~ ~0.3 ~ 0.25 0.2 0.25 0.01 2
execute if score @s mobs.time matches 48.. if score #beat4 mobs.time matches 0 run particle minecraft:poof ^ ^0.1 ^0.8 0.2 0 0.2 0.02 2
execute if score @s mobs.time matches 48 run playsound minecraft:entity.skeleton_horse.ambient hostile @a ~ ~ ~ 1.5 0.6
execute if score @s mobs.time matches 48.. run return 0
execute if score #beat4 mobs.time matches 0 run playsound minecraft:entity.horse.gallop hostile @a ~ ~ ~ 1 0.6
# Up and down the land. What is higher than a block stops it
execute if block ~ ~-1 ~ #mobs:open run tp @s ~ ~-1 ~
execute at @s unless block ^ ^ ^0.9 #mobs:open unless block ^ ^1 ^0.9 #mobs:open run return run function mobs:rider/ghost_gone
execute at @s unless block ^ ^ ^0.9 #mobs:open run tp @s ~ ~1 ~
execute at @s run tp @s ^ ^ ^0.8
execute at @s as @e[distance=..1.3,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $RIDER_TRAMPLE minecraft:mob_attack by @n[type=mannequin,tag=mobs.rider]
