# The next one of the row, a little later than the one before
scoreboard players add #spike mobs.x 1
execute if score #spike mobs.x matches 15.. run return 0
execute store result storage mobs: spike.wait int 1 run scoreboard players get #spike mobs.x
execute if block ~ ~ ~ #mobs:open unless block ~ ~-1 ~ #mobs:open run function mobs:necromancer/spike_at with storage mobs: spike
execute unless block ~ ~ ~ #mobs:open positioned ~ ~1 ~ if block ~ ~ ~ #mobs:open run function mobs:necromancer/spike_at with storage mobs: spike
execute if block ~ ~-1 ~ #mobs:open positioned ~ ~-1 ~ unless block ~ ~-1 ~ #mobs:open run function mobs:necromancer/spike_at with storage mobs: spike
execute positioned ^ ^ ^1.15 run function mobs:necromancer/spike
