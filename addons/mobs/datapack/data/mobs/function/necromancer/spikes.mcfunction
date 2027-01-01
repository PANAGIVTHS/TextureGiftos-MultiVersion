# A row of spikes runs along the ground, towards you
swing @s mainhand
playsound minecraft:entity.evoker.prepare_attack hostile @a ~ ~ ~ 1 0.7
scoreboard players set #spike mobs.x 0
tag @s add mobs.attacker
execute facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..32] feet rotated ~ 0 positioned ^ ^ ^1.5 run function mobs:necromancer/spike
tag @s remove mobs.attacker
