playsound minecraft:entity.iron_golem.attack hostile @a ~ ~ ~ 1.6 0.7
function mobs:rig/strike {ahead:2,range:2,damage:$GOLEM_KICK}
effect give @e[tag=mobs.struck,distance=..8] levitation 1 3 true
