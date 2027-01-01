summon skeleton_horse ~ ~ ~ {NoAI:1b,Invulnerable:1b,Silent:1b,NoGravity:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty",Team:"phantom_bodies",Tags:["mobs.minion","mobs.ghost","mobs.new_part","health_bars.hidden","damage_numbers.hidden"]}
rotate @n[type=skeleton_horse,tag=mobs.new_part,distance=..1] ~ 0
scoreboard players set @n[type=skeleton_horse,tag=mobs.new_part,distance=..1] mobs.time 70
tag @e[type=skeleton_horse,tag=mobs.new_part,distance=..1] remove mobs.new_part
particle minecraft:soul_fire_flame ~ ~1 ~ 0.4 0.8 0.4 0.04 30
