# Once a tick, also if there is no Hollow: whoever died just now
execute as @a[scores={mobs.deaths=1..}] at @s as @n[type=mannequin,tag=mobs.hollow,tag=mobs.angry,distance=..12] run function mobs:hollow/kill/begin
scoreboard players reset @a[scores={mobs.deaths=1..}] mobs.deaths
# In time with steps
scoreboard players operation #step mobs.x = #now mobs.time
scoreboard players operation #step mobs.x %= #8 mobs.time
execute as @e[type=mannequin,tag=mobs.sinks] at @s run tp @s ~ ~-0.016 ~
# What it drags along belongs to it. Without it, it is gone
execute as @e[type=mannequin,tag=mobs.corpse] at @s unless entity @e[type=mannequin,tag=mobs.hollow,distance=..24] run kill @s
