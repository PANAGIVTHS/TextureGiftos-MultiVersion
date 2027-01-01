playsound minecraft:block.rooted_dirt.break hostile @a ~ ~ ~ 1 0.7
execute unless block ~ ~-0.5 ~ air run particle minecraft:block{block_state:"minecraft:coarse_dirt"} ~ ~0.1 ~ 0.5 0.15 0.5 0.1 45
