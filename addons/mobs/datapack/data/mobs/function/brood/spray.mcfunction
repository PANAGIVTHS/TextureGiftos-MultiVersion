execute store result score #turn mobs.x run random value 0..2
execute if score #turn mobs.x matches 0 run function mobs:shots/start {kind:"venom",up:1.4,ahead:2.8,life:40,turn:-9}
execute if score #turn mobs.x matches 1 run function mobs:shots/start {kind:"venom",up:1.4,ahead:2.8,life:40,turn:0}
execute if score #turn mobs.x matches 2 run function mobs:shots/start {kind:"venom",up:1.4,ahead:2.8,life:40,turn:9}
playsound minecraft:entity.llama.spit hostile @a ~ ~ ~ 1.4 0.6
