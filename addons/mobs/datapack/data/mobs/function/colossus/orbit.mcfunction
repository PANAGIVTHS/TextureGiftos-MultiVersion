# As one of them, at it. The last second and a half it flies straight away
scoreboard players remove @s mobs.time 1
execute if score @s mobs.time matches ..0 run return run kill @s
execute unless entity @e[type=mannequin,tag=mobs.colossus,distance=..24] run return run kill @s
execute if score @s mobs.time matches 31.. run rotate @s ~7 0
execute if score @s mobs.time matches 31.. rotated as @s at @n[type=mannequin,tag=mobs.colossus] rotated as @s positioned ^ ^1.2 ^3.6 run tp @s ~ ~ ~
execute if score @s mobs.time matches ..30 rotated as @s run tp @s ^ ^ ^0.6
execute if score @s mobs.time matches ..30 at @s unless block ~ ~ ~ #mobs:open run return run kill @s
execute if score @s mobs.time matches 30 run playsound minecraft:item.trident.throw hostile @a ~ ~ ~ 1 0.8
execute at @s positioned ~ ~-1 ~ as @e[distance=..1.2,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $COLOSSUS_RIB minecraft:mob_attack by @n[type=mannequin,tag=mobs.colossus,distance=..64]
