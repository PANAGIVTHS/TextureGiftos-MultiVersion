# It got here without being seen. Early on it only breathes, later it is over
playsound minecraft:entity.player.breath hostile @a[distance=..8] ~ ~1.5 ~ 1 0.6
execute if score @s mobs.wait matches 35.. run scoreboard players set @s mobs.rest 1
