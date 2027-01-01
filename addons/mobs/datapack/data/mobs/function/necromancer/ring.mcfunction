# All around itself
swing @s offhand
playsound minecraft:entity.evoker.prepare_attack hostile @a ~ ~ ~ 1 0.9
tag @s add mobs.attacker
execute rotated 0 0 positioned ^ ^ ^1.9 if block ~ ~ ~ #mobs:open run function mobs:necromancer/spike_at {wait:4}
execute rotated 45 0 positioned ^ ^ ^1.9 if block ~ ~ ~ #mobs:open run function mobs:necromancer/spike_at {wait:4}
execute rotated 90 0 positioned ^ ^ ^1.9 if block ~ ~ ~ #mobs:open run function mobs:necromancer/spike_at {wait:4}
execute rotated 135 0 positioned ^ ^ ^1.9 if block ~ ~ ~ #mobs:open run function mobs:necromancer/spike_at {wait:4}
execute rotated 180 0 positioned ^ ^ ^1.9 if block ~ ~ ~ #mobs:open run function mobs:necromancer/spike_at {wait:4}
execute rotated 225 0 positioned ^ ^ ^1.9 if block ~ ~ ~ #mobs:open run function mobs:necromancer/spike_at {wait:4}
execute rotated 270 0 positioned ^ ^ ^1.9 if block ~ ~ ~ #mobs:open run function mobs:necromancer/spike_at {wait:4}
execute rotated 315 0 positioned ^ ^ ^1.9 if block ~ ~ ~ #mobs:open run function mobs:necromancer/spike_at {wait:4}
tag @s remove mobs.attacker
