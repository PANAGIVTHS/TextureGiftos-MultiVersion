tag @s add mobs.broken
playsound minecraft:block.bell.use hostile @a ~ ~ ~ 3 0.4
playsound minecraft:entity.iron_golem.damage hostile @a ~ ~ ~ 2 0.5
particle minecraft:soul_fire_flame ~ ~2.5 ~ 0.8 1 0.8 0.2 140
attribute @s armor base set 3
function phantom:api/set {name:"walk_speed",value:1.3}
