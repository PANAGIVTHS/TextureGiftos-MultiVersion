playsound minecraft:entity.turtle.egg_hatch hostile @a ~ ~ ~ 1.5 0.7
particle minecraft:item_slime ~ ~0.5 ~ 0.4 0.4 0.4 0.1 20
summon cave_spider ~0.3 ~0.1 ~0 {Tags:["mobs.minion","mobs.new_part"],DeathLootTable:"minecraft:empty",Team:"phantom_bodies",attributes:[{id:"minecraft:scale",base:0.7},{id:"minecraft:max_health",base:6}],Health:6f}
summon cave_spider ~-0.3 ~0.1 ~0.2 {Tags:["mobs.minion","mobs.new_part"],DeathLootTable:"minecraft:empty",Team:"phantom_bodies",attributes:[{id:"minecraft:scale",base:0.7},{id:"minecraft:max_health",base:6}],Health:6f}
execute as @e[type=cave_spider,tag=mobs.new_part,distance=..2] run damage @s 0.01 minecraft:mob_attack by @p[gamemode=!creative,gamemode=!spectator,distance=..32]
tag @e[type=cave_spider,tag=mobs.new_part,distance=..2] remove mobs.new_part
function mobs:brood/no_egg
