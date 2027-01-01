# Your money or your life
playsound minecraft:entity.pillager.celebrate hostile @a ~ ~ ~ 1 0.8
tellraw @a[distance=..14] [{text:"<Bandit> ",color:"gray"},{text:"Your gold or your life. Throw it on the ground.",color:"white"}]
title @a[distance=..14] actionbar {text:"Throw them gold or emeralds, and they let you go",color:"gold"}
