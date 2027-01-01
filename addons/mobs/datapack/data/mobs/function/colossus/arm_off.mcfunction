# Its arm is gone for good. What was a hand still is one
tag @s add mobs.broken
playsound minecraft:block.bone_block.break hostile @a ~ ~ ~ 2 0.4
playsound minecraft:entity.iron_golem.damage hostile @a ~ ~ ~ 1.5 0.5
particle minecraft:item{item:"minecraft:bone"} ~ ~2.6 ~ 0.8 0.6 0.8 0.15 50
function phantom:api/set {name:"walk_speed",value:1.3}
