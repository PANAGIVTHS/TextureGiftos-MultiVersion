playsound minecraft:entity.goat.ram_impact hostile @a ~ ~ ~ 2 0.6
function mobs:rig/strike {ahead:1.9,range:2.1,damage:$MINOTAUR_TOSS}
effect give @e[tag=mobs.struck,distance=..8] levitation 1 7 true
