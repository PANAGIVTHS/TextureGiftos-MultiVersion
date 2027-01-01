scoreboard players remove #ray mobs.x 1
execute if score #ray mobs.x matches ..0 run return 0
execute unless block ~ ~ ~ #mobs:open run return run particle minecraft:lava ~ ~ ~ 0.1 0.1 0.1 0 2
particle minecraft:flame ~ ~ ~ 0.08 0.08 0.08 0.01 2
particle minecraft:dust{color:[1.0,0.55,0.1],scale:1.6} ~ ~ ~ 0.05 0.05 0.05 0 1
execute positioned ~ ~-0.9 ~ as @e[distance=..1.1,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $GOLEM_BEAM minecraft:in_fire
execute positioned ^ ^-0.03 ^0.5 run function mobs:golem/ray
