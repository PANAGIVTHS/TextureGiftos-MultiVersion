# In a wall: it stays there for a second
tag @s remove mobs.missile
tag @s add mobs.stuck
scoreboard players set @s mobs.time 20
playsound minecraft:item.trident.hit_ground hostile @a ~ ~ ~ 0.8 1.6
