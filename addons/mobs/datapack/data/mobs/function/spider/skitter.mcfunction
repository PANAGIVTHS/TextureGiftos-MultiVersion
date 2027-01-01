execute store result score #side mobs.x run random value 0..1
execute if score #side mobs.x matches 0 run function mobs:rig/push_to {way:90,power:0.8,lift:0.2}
execute if score #side mobs.x matches 1 run function mobs:rig/push_to {way:-90,power:0.8,lift:0.2}
playsound minecraft:entity.spider.step hostile @a ~ ~ ~ 1 1.4
