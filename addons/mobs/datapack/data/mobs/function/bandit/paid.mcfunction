playsound minecraft:entity.item.pickup hostile @a ~ ~ ~ 1 0.8
playsound minecraft:entity.pillager.celebrate hostile @a ~ ~ ~ 1 1.1
execute as @n[type=item,distance=..4] if items entity @s contents #mobs:bribes run kill @s
tellraw @a[distance=..16] [{text:"<Bandit> ",color:"gray"},{text:"A pleasure. Now get lost.",color:"white"}]
tag @e[type=mannequin,tag=mobs.band,distance=..32] add mobs.bribed
