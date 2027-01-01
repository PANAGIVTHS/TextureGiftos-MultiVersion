particle minecraft:soul ~ ~0.3 ~ 0.3 0.2 0.3 0.04 14
particle minecraft:block{block_state:"minecraft:soul_soil"} ~ ~0.2 ~ 0.4 0.3 0.4 0.1 50
playsound minecraft:block.soul_soil.break hostile @a ~ ~ ~ 1.4 0.6
summon skeleton ~ ~ ~ {Tags:["mobs.minion","mobs.new_part"],DeathLootTable:"minecraft:empty",equipment:{mainhand:{id:"minecraft:stone_sword",count:1},head:{id:"minecraft:chainmail_helmet",count:1}},drop_chances:{mainhand:0f,head:0f}}
scoreboard players set @e[type=skeleton,tag=mobs.new_part,distance=..1] mobs.time 40
# On its side, so that its spikes do not hurt them
team join phantom_bodies @e[type=skeleton,tag=mobs.new_part]
tag @e[type=skeleton,tag=mobs.new_part] remove mobs.new_part
