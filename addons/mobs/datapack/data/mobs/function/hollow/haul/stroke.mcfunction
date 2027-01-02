# Earth flies
playsound minecraft:block.rooted_dirt.break hostile @a ~ ~ ~ 2 0.5
playsound minecraft:entity.zombie.attack_wooden_door hostile @a ~ ~ ~ 0.5 0.5
execute at @n[type=marker,tag=mobs.hole] if block ~ ~-1 ~ #minecraft:mineable/pickaxe run playsound minecraft:block.stone.break hostile @a ~ ~ ~ 2 0.5
execute at @n[type=marker,tag=mobs.hole] unless block ~ ~-1 ~ #minecraft:mineable/pickaxe run particle minecraft:block{block_state:"minecraft:dirt"} ~ ~0.4 ~ 0.7 0.3 0.7 0.3 24
execute at @n[type=marker,tag=mobs.hole] if block ~ ~-1 ~ #minecraft:mineable/pickaxe run particle minecraft:block{block_state:"minecraft:stone"} ~ ~0.4 ~ 0.7 0.3 0.7 0.3 24
