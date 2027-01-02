# Bent down to them, its face comes open
function mobs:hollow/anim/crawl_idle/play
scoreboard players set @s mobs.time 15
playsound minecraft:entity.creaking.activate hostile @a[distance=..16] ~ ~ ~ 1.6 0.6
playsound minecraft:entity.allay.death hostile @a[distance=..16] ~ ~ ~ 1.2 0.5
