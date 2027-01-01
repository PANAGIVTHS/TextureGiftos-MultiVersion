playsound minecraft:entity.wandering_trader.ambient hostile @a ~ ~ ~ 1 1.3
tellraw @a[distance=..14] [{text:"<Piper> ",color:"gray"},{text:"A coin for the piper, and my friends stay with me. Gold or emeralds, whatever you have.",color:"white"}]
title @a[distance=..14] actionbar {text:"Throw him gold or emeralds, and he will leave you something",color:"yellow"}
