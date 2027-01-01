# A snap of its fingers, and something is wrong with you
playsound minecraft:block.wooden_button.click_on hostile @a ~ ~ ~ 1.6 0.7
playsound minecraft:entity.evoker.cast_spell hostile @a ~ ~ ~ 0.7 1.6
execute store result score #curse mobs.x run random value 1..4
execute if score #curse mobs.x matches 1 run effect give @p[gamemode=!creative,gamemode=!spectator,distance=..12] weakness 7 0
execute if score #curse mobs.x matches 2 run effect give @p[gamemode=!creative,gamemode=!spectator,distance=..12] hunger 10 1
execute if score #curse mobs.x matches 3 run effect give @p[gamemode=!creative,gamemode=!spectator,distance=..12] mining_fatigue 8 1
execute if score #curse mobs.x matches 4 run effect give @p[gamemode=!creative,gamemode=!spectator,distance=..12] darkness 5 0
execute at @p[gamemode=!creative,gamemode=!spectator,distance=..12] run particle minecraft:witch ~ ~1 ~ 0.3 0.6 0.3 0 16
