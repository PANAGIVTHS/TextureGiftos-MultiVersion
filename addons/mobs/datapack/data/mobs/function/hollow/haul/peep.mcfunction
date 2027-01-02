execute at @n[type=marker,tag=mobs.hole] positioned ~ ~-1 ~ run function mobs:hollow/haul/dig_out
execute at @n[type=marker,tag=mobs.hole] positioned ~ ~-2 ~ run function mobs:hollow/haul/dig_out
playsound minecraft:block.rooted_dirt.break hostile @a ~ ~-1 ~ 2 0.5
