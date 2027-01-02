# Once a tick, also if there is no Hollow: whoever died just now
execute as @a[scores={mobs.deaths=1..}] at @s as @n[type=mannequin,tag=mobs.hollow,tag=mobs.angry,distance=..12] run function mobs:hollow/kill/begin
scoreboard players reset @a[scores={mobs.deaths=1..}] mobs.deaths
# In time with steps
scoreboard players operation #step mobs.x = #now mobs.time
scoreboard players operation #step mobs.x %= #8 mobs.time
execute as @e[type=mannequin,tag=mobs.sinks] at @s run tp @s ~ ~-0.016 ~
# A body belongs to it. A minute without it, and the body is gone
execute if score #beat20 mobs.time matches 0 as @e[type=mannequin,tag=mobs.corpse] at @s run function mobs:hollow/kill/alone
# The ones that are not there
execute as @a[scores={mobs.fakes=1..}] at @s run function mobs:hollow/fakes/turning
execute as @e[type=item_display,tag=mobs.fake] at @s run function mobs:hollow/fakes/tick
