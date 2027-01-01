# Macro: {damage}
$execute store success score #hit mobs.x run damage @s $(damage) minecraft:mob_projectile by @n[type=mannequin,tag=mobs.dusk]
execute at @s run playsound minecraft:entity.arrow.hit_player hostile @a ~ ~ ~ 1 0.6
execute if score #hit mobs.x matches 1 run function mobs:dusk/blight
