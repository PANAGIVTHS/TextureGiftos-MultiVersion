function mobs:rig/push {power:0.55,lift:0.3}
function mobs:rig/strike {ahead:1.2,range:1.9,damage:$RATS_WAVE}
execute if entity @e[tag=mobs.struck,distance=..12] run effect give @e[tag=mobs.struck,distance=..12] slowness 2 1
playsound minecraft:entity.silverfish.step hostile @a ~ ~ ~ 1.3 0.6
particle minecraft:block{block_state:"minecraft:coarse_dirt"} ~ ~0.1 ~ 0.4 0.1 0.4 0.1 20
