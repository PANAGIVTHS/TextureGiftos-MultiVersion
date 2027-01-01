function mobs:more/take_it {what:"#mobs:bribes",much:"one"}
execute unless entity @s[tag=mobs.got_it] run return 0
playsound minecraft:entity.item.pickup hostile @a ~ ~ ~ 1 0.9
playsound minecraft:entity.wandering_trader.yes hostile @a ~ ~ ~ 1 1.2
tellraw @a[distance=..14] [{text:"<Piper> ",color:"gray"},{text:"Listen well, this one is for you.",color:"white"}]
effect give @p[distance=..10] speed 90 0
effect give @p[distance=..10] luck 300 0
effect give @p[distance=..10] hero_of_the_village 120 0
execute rotated ~ 0 run loot spawn ^ ^1 ^0.6 loot mobs:piper_gift
