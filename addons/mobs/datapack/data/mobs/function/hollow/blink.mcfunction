# They look at it, and everything goes dark for a moment. Then it is somewhere else, and closer
effect give @a[distance=..64,gamemode=!creative,gamemode=!spectator] blindness 2 0 true
execute as @a[distance=..64,gamemode=!creative,gamemode=!spectator] at @s run playsound minecraft:ambient.cave hostile @s ~ ~ ~ 1 1.6
playsound minecraft:block.fire.extinguish hostile @a[distance=..64] ~ ~ ~ 1 0.5
scoreboard players set @s mobs.rest 0
scoreboard players set @s mobs.spotted 0
scoreboard players remove @s mobs.near 6
execute if score @s mobs.near matches ..5 run scoreboard players set @s mobs.near 6
# It got away with it: that look only counts half of the time
execute if score @s mobs.glance matches 1.. positioned ~-64 ~-3.5 ~-64 if entity @a[gamemode=!creative,gamemode=!spectator,dx=127,dy=6,dz=127] if predicate {condition:"random_chance",type:"random_chance",chance:0.5} run scoreboard players remove @s mobs.glance 1
# Whoever turns around now may see one that is not there
execute if predicate {condition:"random_chance",type:"random_chance",chance:0.5} as @a[distance=..24,gamemode=!creative,gamemode=!spectator] at @s run function mobs:hollow/fakes/watch {ticks:60}
tag @s add mobs.unseen
tag @s remove mobs.noticing
scoreboard players set @s mobs.dark 16
