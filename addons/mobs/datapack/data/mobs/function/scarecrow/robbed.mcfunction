# As a player who cut crops, at them
tag @e[type=mannequin,tag=mobs.scarecrow,distance=..20] add mobs.called
execute if entity @e[type=mannequin,tag=mobs.scarecrow,distance=..20] run playsound minecraft:block.wood.hit hostile @a ~ ~ ~ 1 0.5
