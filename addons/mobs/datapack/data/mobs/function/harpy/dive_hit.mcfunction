# Takes you along, and lets go
function mobs:rig/strike {ahead:0.8,range:2.1,damage:$HARPY_DIVE}
playsound minecraft:entity.phantom.bite hostile @a ~ ~ ~ 1 1
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12
effect give @e[tag=mobs.struck,distance=..12] levitation 1 11 true
execute if entity @e[tag=mobs.struck,distance=..12] run playsound minecraft:entity.parrot.imitate.ghast hostile @a ~ ~ ~ 1 1.2
