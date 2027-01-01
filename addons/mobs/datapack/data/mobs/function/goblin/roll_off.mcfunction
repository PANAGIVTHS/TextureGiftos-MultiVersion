playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 0.6 1.6
tag @s add mobs.locked
execute if predicate {condition:"random_chance",type:"random_chance",chance:0.5} run return run function mobs:rig/push_to {way:65,power:0.75,lift:0.1}
function mobs:rig/push_to {way:-65,power:0.75,lift:0.1}
