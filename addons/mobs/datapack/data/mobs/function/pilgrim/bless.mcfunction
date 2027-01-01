# For whoever gave them bread
function mobs:more/take_it {what:"#mobs:alms",much:"all"}
execute unless entity @s[tag=mobs.got_it] run return 0
playsound minecraft:block.bell.resonate hostile @a ~ ~ ~ 0.7 1.4
playsound minecraft:block.beacon.activate hostile @a ~ ~ ~ 0.6 1.5
effect give @p[distance=..8] regeneration 12 0
effect give @p[distance=..8] resistance 60 0
execute at @p[distance=..8] run particle minecraft:end_rod ~ ~1 ~ 0.4 0.7 0.4 0.02 25
execute rotated ~ 0 run loot spawn ^ ^1 ^0.6 loot mobs:pilgrim_gift
