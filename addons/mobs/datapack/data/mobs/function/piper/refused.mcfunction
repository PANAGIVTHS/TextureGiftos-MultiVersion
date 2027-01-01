playsound minecraft:entity.wandering_trader.no hostile @a ~ ~ ~ 1 1.1
tellraw @a[distance=..14] [{text:"<Piper> ",color:"gray"},{text:"No? They were hungry anyway.",color:"white"}]
tag @e[type=mannequin,tag=mobs.piped,distance=..32] add mobs.called
