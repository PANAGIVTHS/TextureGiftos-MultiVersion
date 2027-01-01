function mobs:rig/strike {ahead:1.7,range:1.7,damage:$SCORPION_STING}
execute if entity @e[tag=mobs.struck,distance=..12] run effect give @e[tag=mobs.struck,distance=..12] poison 6 1
playsound minecraft:entity.bee.sting hostile @a ~ ~ ~ 1.2 0.6
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:item_slime ~ ~1 ~ 0.2 0.3 0.2 0.05 10
