# An egg behind it, which opens after a while. Break it in time
execute store result score #eggs mobs.x if entity @e[type=marker,tag=mobs.egg_sac,distance=..32]
execute if score #eggs mobs.x matches 4.. run return 0
playsound minecraft:entity.turtle.lay_egg hostile @a ~ ~ ~ 1.5 0.5
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^-2.6 run function mobs:brood/egg
