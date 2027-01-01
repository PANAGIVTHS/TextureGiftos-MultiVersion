# A skull out of his pocket
swing @s offhand
function mobs:shots/hurl {item:{id:"minecraft:skeleton_skull",count:1},kind:"skull",up:1.5,ahead:0.8,life:36,turn:0}
playsound minecraft:entity.snowball.throw hostile @a ~ ~ ~ 1 0.5
playsound minecraft:entity.skeleton.ambient hostile @a ~ ~ ~ 0.8 0.7
