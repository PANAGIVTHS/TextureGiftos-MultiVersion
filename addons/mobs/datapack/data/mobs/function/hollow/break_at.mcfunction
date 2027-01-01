playsound minecraft:entity.zombie.break_wooden_door hostile @a ~ ~ ~ 1.6 0.6
execute if block ~ ~ ~ #minecraft:wooden_doors run setblock ~ ~ ~ air destroy
execute if block ~ ~ ~ #mobs:window run setblock ~ ~ ~ air destroy
execute if block ~ ~1 ~ #mobs:window run setblock ~ ~1 ~ air destroy
execute if block ~ ~-1 ~ #mobs:window run setblock ~ ~-1 ~ air destroy
particle minecraft:poof ~ ~0.8 ~ 0.4 0.6 0.4 0.05 20
