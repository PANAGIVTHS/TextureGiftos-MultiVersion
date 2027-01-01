# Below half of his health the horse burns
tag @s add mobs.broken
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1 1.2
playsound minecraft:entity.skeleton_horse.death hostile @a ~ ~ ~ 2 0.5
particle minecraft:soul_fire_flame ~ ~2 ~ 0.8 1 0.8 0.2 160
function phantom:api/set {name:"walk_speed",value:1.25}
