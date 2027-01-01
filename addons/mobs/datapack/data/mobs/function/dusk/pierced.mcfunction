execute store success score #hit mobs.x run damage @s $DUSK_PIERCE minecraft:mob_projectile by @n[type=mannequin,tag=mobs.dusk]
execute if score #hit mobs.x matches 1 run function mobs:dusk/blight
