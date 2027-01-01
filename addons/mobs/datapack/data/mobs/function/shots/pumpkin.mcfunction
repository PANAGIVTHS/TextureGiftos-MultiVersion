# It bursts, and the straw burns
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 0.7 1.3
playsound minecraft:block.pumpkin.carve hostile @a ~ ~ ~ 1 0.6
particle minecraft:block{block_state:"minecraft:pumpkin"} ~ ~ ~ 0.5 0.4 0.5 0.1 50
particle minecraft:flame ~ ~ ~ 0.4 0.3 0.4 0.1 40
execute positioned ~ ~ ~ if block ~ ~ ~ #mobs:open positioned ~ ~-0.6 ~ if block ~ ~ ~ #mobs:open run function mobs:zones/start {kind:"fire",life:80}
execute positioned ~1.3 ~ ~0.4 if block ~ ~ ~ #mobs:open positioned ~ ~-0.6 ~ if block ~ ~ ~ #mobs:open run function mobs:zones/start {kind:"fire",life:80}
execute positioned ~-0.9 ~ ~1.1 if block ~ ~ ~ #mobs:open positioned ~ ~-0.6 ~ if block ~ ~ ~ #mobs:open run function mobs:zones/start {kind:"fire",life:80}
execute positioned ~-0.3 ~ ~-1.3 if block ~ ~ ~ #mobs:open positioned ~ ~-0.6 ~ if block ~ ~ ~ #mobs:open run function mobs:zones/start {kind:"fire",life:80}
