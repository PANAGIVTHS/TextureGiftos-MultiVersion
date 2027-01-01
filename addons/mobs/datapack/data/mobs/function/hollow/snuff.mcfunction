# The flame is out, and the torch lies on the ground
execute at @n[type=marker,tag=mobs.wick,distance=..6] run playsound minecraft:block.candle.extinguish hostile @a ~ ~ ~ 2 0.5
execute at @n[type=marker,tag=mobs.wick,distance=..6] run particle minecraft:smoke ~ ~ ~ 0.1 0.1 0.1 0.02 20
execute store result score #grief mobs.x run gamerule mob_griefing
execute if score #grief mobs.x matches 1 at @n[type=marker,tag=mobs.wick,distance=..6] if block ~ ~ ~ #mobs:small_light run setblock ~ ~ ~ air destroy
kill @e[type=marker,tag=mobs.wick]
scoreboard players set @s mobs.wait 20
