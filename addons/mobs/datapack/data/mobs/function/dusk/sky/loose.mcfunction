# Straight up. A ring on the ground shows where they come down. Once his armour of shade is gone, two more rings follow
playsound minecraft:entity.arrow.shoot hostile @a ~ ~ ~ 1.6 0.5
particle minecraft:end_rod ~ ~4 ~ 0.2 1.5 0.2 0.05 30
execute at @p[gamemode=!creative,gamemode=!spectator,distance=..64] run summon marker ~ ~ ~ {Tags:["mobs.dusk_rain","mobs.new_part"]}
execute if entity @s[tag=mobs.broken] at @p[gamemode=!creative,gamemode=!spectator,distance=..64] run summon marker ~4 ~ ~2 {Tags:["mobs.dusk_rain","mobs.new_part"]}
execute if entity @s[tag=mobs.broken] at @p[gamemode=!creative,gamemode=!spectator,distance=..64] run summon marker ~-3 ~ ~-4 {Tags:["mobs.dusk_rain","mobs.new_part"]}
scoreboard players set @e[type=marker,tag=mobs.new_part,tag=mobs.dusk_rain] mobs.time 60
tag @e[type=marker,tag=mobs.dusk_rain] remove mobs.new_part
