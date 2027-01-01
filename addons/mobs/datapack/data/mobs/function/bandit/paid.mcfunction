playsound minecraft:entity.item.pickup hostile @a ~ ~ ~ 1 0.8
playsound minecraft:entity.pillager.celebrate hostile @a ~ ~ ~ 1 1.1
function mobs:more/take_it {what:"#mobs:bribes",much:"all"}
tellraw @a[distance=..16] [{text:"<Bandit> ",color:"gray"},{text:"A pleasure. Now get lost.",color:"white"}]
tag @e[type=mannequin,tag=mobs.band,distance=..32] add mobs.bribed
