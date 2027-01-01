scoreboard players set @s mobs.blight 0
scoreboard players set @s mobs.marked 0
playsound minecraft:block.amethyst_cluster.break hostile @a ~ ~ ~ 1.6 0.5
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 0.7 1.6
particle minecraft:dust{color:[0.6,0.2,1.0],scale:1.2} ~ ~0.8 ~ 0.7 0.5 0.7 0 22
particle minecraft:witch ~ ~0.5 ~ 0.6 0.4 0.6 0.1 12
damage @s $DUSK_BLIGHT mobs:blight by @n[type=mannequin,tag=mobs.dusk]
