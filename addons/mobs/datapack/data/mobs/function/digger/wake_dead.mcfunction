# He knocks on the ground, and one of his graves answers
swing @s mainhand
playsound minecraft:block.bell.use hostile @a ~ ~ ~ 1 0.5
playsound minecraft:block.rooted_dirt.break hostile @a ~ ~ ~ 1.5 0.5
execute store result score #dead mobs.x if entity @e[type=mannequin,tag=mobs.ghoul,distance=..32]
execute if score #dead mobs.x matches 2.. run return 0
execute rotated ~ 0 positioned ^1.5 ^ ^1.5 if block ~ ~1 ~ #mobs:open run function mobs:more/raise
