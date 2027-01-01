# As a part of it, once a second
execute unless entity @s[tag=mobs.totem_main] run return 0
execute unless entity @e[type=mannequin,tag=mobs.antlered,distance=..56] run return run function mobs:antlered/totem_gone
execute as @e[type=interaction,tag=mobs.totem_touch,distance=..1] if data entity @s attack run function mobs:antlered/totem_hit
execute if score @s mobs.state matches ..0 run return run function mobs:antlered/totem_gone
effect give @e[type=mannequin,tag=mobs.antlered,distance=..56] instant_health 1 0 true
particle minecraft:happy_villager ~ ~1.6 ~ 0.4 0.5 0.4 0 8
execute at @n[type=mannequin,tag=mobs.antlered] run particle minecraft:happy_villager ~ ~2 ~ 0.5 0.8 0.5 0 6
