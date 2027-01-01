# The last one of them
playsound minecraft:entity.blaze.hurt hostile @a ~ ~ ~ 1.5 0.5
playsound minecraft:block.bell.resonate hostile @a ~ ~ ~ 1.5 0.6
particle minecraft:flame ~ ~1 ~ 0.4 0.8 0.4 0.12 90
effect give @s strength infinite 1
effect give @s speed infinite 1
effect give @s fire_resistance infinite 0 true
effect give @s instant_health 1 2
tag @s add mobs.last_one
