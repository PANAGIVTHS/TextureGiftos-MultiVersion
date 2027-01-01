playsound minecraft:entity.bat.death hostile @a ~ ~ ~ 1 0.9
summon bat ~0.3 ~1.4 ~0.2 {Tags:["mobs.minion","mobs.new_part"],DeathLootTable:"minecraft:empty",Team:"phantom_bodies",Silent:1b}
summon bat ~-0.3 ~1.8 ~0.1 {Tags:["mobs.minion","mobs.new_part"],DeathLootTable:"minecraft:empty",Team:"phantom_bodies",Silent:1b}
summon bat ~0 ~1.1 ~-0.3 {Tags:["mobs.minion","mobs.new_part"],DeathLootTable:"minecraft:empty",Team:"phantom_bodies",Silent:1b}
summon bat ~0.2 ~2 ~-0.2 {Tags:["mobs.minion","mobs.new_part"],DeathLootTable:"minecraft:empty",Team:"phantom_bodies",Silent:1b}
scoreboard players set @e[type=bat,tag=mobs.new_part,distance=..4] mobs.time 7
tag @e[type=bat,tag=mobs.new_part,distance=..4] remove mobs.new_part
