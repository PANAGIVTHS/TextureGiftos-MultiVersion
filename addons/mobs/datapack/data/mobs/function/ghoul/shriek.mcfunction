# The others around it crawl out of the ground
playsound minecraft:entity.zombie_villager.cure hostile @a ~ ~ ~ 0.8 1.6
playsound minecraft:entity.warden.nearby_close hostile @a ~ ~ ~ 1 1.6
execute as @e[type=mannequin,tag=mobs.buried,distance=..20] run tag @s add mobs.called
