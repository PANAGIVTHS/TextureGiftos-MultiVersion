# What he dug up goes to whoever brought him bones
function mobs:more/take_it {what:"#mobs:carrion",much:"all"}
execute unless entity @s[tag=mobs.got_it] run function mobs:more/take_it {what:"#mobs:bones",much:"all"}
execute unless entity @s[tag=mobs.got_it] run return 0
execute rotated ~ 0 run loot spawn ^ ^1 ^0.6 loot mobs:digger_find
playsound minecraft:entity.wandering_trader.yes hostile @a ~ ~ ~ 1 0.5
tellraw @a[distance=..8] [{text:"<Gravedigger> ",color:"gray"},{text:"Good. That one was still missing. This came out of the ground.",color:"white"}]
