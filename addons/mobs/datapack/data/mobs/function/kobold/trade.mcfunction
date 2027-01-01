# Ore for what it has in its pack
execute as @n[type=item,distance=..3.5] if items entity @s contents #mobs:ores run kill @s
execute rotated ~ 0 run loot spawn ^ ^0.8 ^0.5 loot mobs:kobold_trade
playsound minecraft:entity.fox.eat hostile @a ~ ~ ~ 1 1.3
particle minecraft:happy_villager ~ ~1 ~ 0.3 0.3 0.3 0 8
tellraw @a[distance=..10] [{text:"<Kobold> ",color:"gray"},{text:"Ooh! Shiny! Here, here. You take. We friends now.",color:"white"}]
