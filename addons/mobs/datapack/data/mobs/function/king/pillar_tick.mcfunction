# As the place where it comes up, at it
scoreboard players remove @s mobs.time 1
execute if score @s mobs.time matches ..0 run return run kill @s
execute if score @s mobs.time matches 13.. if score #beat4 mobs.time matches 0 run particle minecraft:small_flame ~ ~0.1 ~ 0.6 0 0.6 0.01 12
execute if score @s mobs.time matches 12 run playsound minecraft:entity.blaze.shoot hostile @a ~ ~ ~ 1.4 0.6
execute if score @s mobs.time matches ..12 run particle minecraft:flame ~ ~1.4 ~ 0.35 1.2 0.35 0.05 24
execute if score @s mobs.time matches ..12 run particle minecraft:lava ~ ~0.1 ~ 0.3 0 0.3 0 1
execute if score @s mobs.time matches ..12 as @e[distance=..1.4,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $KING_FIRE minecraft:in_fire
