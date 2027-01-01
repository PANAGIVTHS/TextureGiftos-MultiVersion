# Smoke, and it is gone
playsound minecraft:entity.enderman.teleport hostile @a ~ ~ ~ 0.7 1.5
playsound minecraft:block.fire.extinguish hostile @a ~ ~ ~ 0.6 1.4
particle minecraft:large_smoke ~ ~1 ~ 0.3 0.7 0.3 0.03 40
particle minecraft:dust{color:[0.45,0.2,0.75],scale:1.4} ~ ~1 ~ 0.3 0.7 0.3 0 25
tag @s add mobs.gone
data modify entity @s profile set value {texture:"mobs:entity/empty"}
data modify entity @s CustomName set value ""
data remove entity @s equipment
