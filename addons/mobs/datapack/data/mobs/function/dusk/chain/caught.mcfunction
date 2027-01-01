# As whoever it caught: held where it stands for two seconds. A raised shield stops it
kill @n[type=marker,tag=mobs.tendril]
execute store success score #hit mobs.x run damage @s $DUSK_CHAIN minecraft:mob_projectile by @n[type=mannequin,tag=mobs.dusk]
execute if score #hit mobs.x matches 0 run return 0
function mobs:dusk/blight
scoreboard players set @s mobs.rooted 40
effect give @s minecraft:slowness 2 9 true
attribute @s minecraft:jump_strength modifier add mobs:rooted -1 add_multiplied_total
execute at @s run playsound minecraft:block.sculk_catalyst.bloom hostile @a ~ ~ ~ 2 0.5
