# They follow you for a while. Under a roof they lose you
playsound minecraft:entity.parrot.imitate.phantom hostile @a ~ ~ ~ 2 0.6
playsound minecraft:entity.bat.takeoff hostile @a ~ ~ ~ 2 0.6
particle minecraft:squid_ink ~ ~3 ~ 0.8 0.6 0.8 0.1 12
execute if entity @e[type=marker,tag=mobs.murder,distance=..48] run return 0
summon marker ~ ~3 ~ {Tags:["mobs.murder"]}
scoreboard players set @n[type=marker,tag=mobs.murder] mobs.time 130
function mobs:antlered/crows_here
