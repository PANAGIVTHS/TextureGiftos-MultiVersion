execute store result score #sob mobs.x run random value 1..3
execute if score #sob mobs.x matches 1 run playsound minecraft:entity.ghast.ambient hostile @a ~ ~ ~ 0.5 1.9
execute if score #sob mobs.x matches 2 run playsound minecraft:entity.allay.hurt hostile @a ~ ~ ~ 0.6 0.5
execute if score #sob mobs.x matches 3 run playsound minecraft:entity.ghast.warn hostile @a ~ ~ ~ 0.25 1.8
