# Three skeletons climb out of the ground, as long as there are not too many
swing @s mainhand
playsound minecraft:entity.evoker.prepare_summon hostile @a ~ ~ ~ 1 0.6
particle minecraft:soul_fire_flame ~ ~2.4 ~ 0.3 0.3 0.3 0.06 40
execute store result score #minions mobs.x if entity @e[type=skeleton,tag=mobs.minion,distance=..32]
execute if score #minions mobs.x matches 4.. run return 0
execute positioned ~2.5 ~ ~1 if block ~ ~1 ~ #mobs:open run function mobs:necromancer/skeleton
execute positioned ~-2.5 ~ ~1 if block ~ ~1 ~ #mobs:open run function mobs:necromancer/skeleton
execute positioned ~ ~ ~-2.5 if block ~ ~1 ~ #mobs:open run function mobs:necromancer/skeleton
