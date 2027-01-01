execute rotated ~ 0 run loot spawn ^ ^1 ^0.6 loot mobs:hag_brew
playsound minecraft:entity.witch.celebrate hostile @a ~ ~ ~ 1 1
playsound minecraft:item.bottle.fill hostile @a ~ ~ ~ 1 1
tellraw @a[distance=..14] [{text:"<Marsh Hag> ",color:"gray"},{text:"There. Drink it while it is warm. Come back if you bring more.",color:"white"}]
particle minecraft:witch ~ ~1.2 ~ 0.4 0.5 0.4 0 20
