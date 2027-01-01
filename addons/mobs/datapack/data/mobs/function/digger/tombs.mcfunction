# Once a second, as a finished grave: did somebody open it?
execute if entity @e[type=mannequin,tag=mobs.digging,distance=..12] run return 0
execute if entity @s[tag=mobs.tomb_new] run return run function mobs:digger/close
execute if block ~ ~-1 ~ #mobs:soil if block ^ ^-1 ^1 #mobs:soil run return 0
execute as @e[type=mannequin,tag=mobs.digger,distance=..24] run scoreboard players set @s mobs.wait 1
execute if entity @e[type=mannequin,tag=mobs.digger,distance=..24] run playsound minecraft:entity.villager.no hostile @a ~ ~ ~ 1.5 0.4
execute store result score #risen mobs.x run random value 1..3
execute if score #risen mobs.x matches 1 if block ~ ~1 ~ #mobs:open if entity @a[distance=..12] run function mobs:more/raise
kill @s
