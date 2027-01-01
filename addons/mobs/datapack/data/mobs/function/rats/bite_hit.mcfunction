function mobs:rig/strike {ahead:0.8,range:1.5,damage:$RATS_BITE}
execute if entity @e[tag=mobs.struck,distance=..12] run effect give @e[tag=mobs.struck,distance=..12] hunger 6 1
playsound minecraft:entity.fox.bite hostile @a ~ ~ ~ 0.8 1.4
