swing @s mainhand
playsound minecraft:entity.blaze.shoot hostile @a ~ ~ ~ 0.8 0.6
playsound minecraft:particle.soul_escape hostile @a ~ ~ ~ 3 0.7
execute positioned ~ ~1.8 ~ facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..32] eyes positioned ^ ^ ^0.8 run summon marker ~ ~ ~ {Tags:["mobs.bolt","mobs.new_part"]}
execute positioned ~ ~1.8 ~ facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..32] eyes as @e[type=marker,tag=mobs.new_part,distance=..3] run function mobs:necromancer/bolt_start
