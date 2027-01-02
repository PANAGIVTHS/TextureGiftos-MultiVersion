execute if block ~ ~ ~ #mobs:open if block ~ ~1 ~ #mobs:open unless block ~ ~-1 ~ #mobs:open align y run return run summon marker ~ ~ ~ {Tags:["mobs.fake_spot"]}
scoreboard players add #fall mobs.x 1
execute if score #fall mobs.x matches 7.. run return 0
execute positioned ~ ~-1 ~ run function mobs:hollow/fakes/floor
