scoreboard players remove @s mobs.time 1
execute as @n[type=interaction,tag=mobs.egg_touch,distance=..0.6] if data entity @s attack run return run function mobs:brood/smash_egg
execute if score @s mobs.time matches 1..40 if score #beat4 mobs.time matches 0 run playsound minecraft:entity.turtle.egg_crack hostile @a ~ ~ ~ 1 0.7
execute if score @s mobs.time matches 1..40 if score #beat4 mobs.time matches 0 run particle minecraft:item_slime ~ ~0.5 ~ 0.3 0.3 0.3 0 4
execute if score @s mobs.time matches ..0 run function mobs:brood/hatch
