# As a wave of fire, at it
scoreboard players remove @s mobs.time 1
execute if score @s mobs.time matches ..0 run return run kill @s
execute rotated as @s run tp @s ^ ^ ^0.55
execute at @s unless block ~ ~0.2 ~ #mobs:open run tp @s ~ ~1 ~
execute at @s unless block ~ ~0.2 ~ #mobs:open run return run kill @s
execute at @s if block ~ ~-0.6 ~ #mobs:open run tp @s ~ ~-1 ~
execute at @s run particle minecraft:flame ~ ~0.4 ~ 0.25 0.45 0.25 0.02 9
execute at @s run particle minecraft:lava ~ ~0.2 ~ 0.2 0 0.2 0 1
execute at @s if score #beat4 mobs.time matches 0 run playsound minecraft:block.fire.ambient hostile @a ~ ~ ~ 1.2 0.7
execute at @s as @e[distance=..1.2,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $KING_FIRE minecraft:in_fire
