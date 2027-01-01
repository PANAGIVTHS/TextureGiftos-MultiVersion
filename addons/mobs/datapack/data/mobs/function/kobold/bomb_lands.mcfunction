# It does not go off yet: it lies there and hisses
tag @s add mobs.fused
scoreboard players set @s mobs.time 24
# Down to the ground
execute at @s if block ~ ~-0.3 ~ #mobs:open run tp @s ~ ~-0.3 ~
execute at @s if block ~ ~-0.3 ~ #mobs:open run tp @s ~ ~-0.3 ~
execute at @s if block ~ ~-0.3 ~ #mobs:open run tp @s ~ ~-0.3 ~
execute at @s if block ~ ~-0.3 ~ #mobs:open run tp @s ~ ~-0.3 ~
execute at @s if block ~ ~-0.3 ~ #mobs:open run tp @s ~ ~-0.3 ~
execute at @s if block ~ ~-0.3 ~ #mobs:open run tp @s ~ ~-0.3 ~
playsound minecraft:block.anvil.place hostile @a ~ ~ ~ 0.3 1.8
execute if entity @e[distance=..1.1,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run scoreboard players set @s mobs.time 6
