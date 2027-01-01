# A backflip away from whoever is too close
playsound minecraft:entity.breeze.jump hostile @a ~ ~ ~ 1.2 0.8
particle minecraft:poof ~ ~0.2 ~ 0.4 0.1 0.4 0.05 12
tag @s add mobs.locked
function mobs:rig/push {power:-1.5,lift:0.5}
