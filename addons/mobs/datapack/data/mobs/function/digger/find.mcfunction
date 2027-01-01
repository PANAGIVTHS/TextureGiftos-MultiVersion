# What he dug up goes to whoever brought him bones
execute as @n[type=item,distance=..4] if items entity @s contents #mobs:carrion run kill @s
execute as @n[type=item,distance=..4] if items entity @s contents #mobs:bones run kill @s
execute rotated ~ 0 run loot spawn ^ ^1 ^0.6 loot mobs:digger_find
playsound minecraft:entity.wandering_trader.yes hostile @a ~ ~ ~ 1 0.5
tellraw @a[distance=..8] [{text:"<Gravedigger> ",color:"gray"},{text:"Good. That one was still missing. This came out of the ground.",color:"white"}]
