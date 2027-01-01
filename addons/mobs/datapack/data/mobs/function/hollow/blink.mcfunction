# They look at it, and everything goes dark for a moment. Then it is somewhere else, and closer
effect give @a[distance=..64,gamemode=!creative,gamemode=!spectator] blindness 2 0 true
execute as @a[distance=..64,gamemode=!creative,gamemode=!spectator] at @s run playsound minecraft:ambient.cave hostile @s ~ ~ ~ 1 1.6
playsound minecraft:block.fire.extinguish hostile @a[distance=..64] ~ ~ ~ 1 0.5
scoreboard players set @s mobs.rest 0
scoreboard players remove @s mobs.near 6
execute if score @s mobs.near matches ..5 run scoreboard players set @s mobs.near 6
tag @s add mobs.unseen
tag @s remove mobs.noticing
scoreboard players set @s mobs.dark 16
