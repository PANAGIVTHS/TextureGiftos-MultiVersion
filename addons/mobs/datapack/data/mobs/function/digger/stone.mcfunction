# The gravestone, and now and then a flower or a candle
execute as @n[type=marker,tag=mobs.tomb_new,distance=..4] at @s run function mobs:digger/headstone
tag @s remove mobs.digging
playsound minecraft:block.stone.place hostile @a ~ ~ ~ 1 0.7
