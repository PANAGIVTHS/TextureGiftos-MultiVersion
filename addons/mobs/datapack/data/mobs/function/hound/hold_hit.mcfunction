function mobs:rig/strike {ahead:1.3,range:1.5,damage:$HOUND_BITE}
playsound minecraft:entity.evoker_fangs.attack hostile @a ~ ~ ~ 0.8 1.2
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12
effect give @e[tag=mobs.struck,distance=..12] slowness 1 5 true
execute if entity @e[tag=mobs.struck,distance=..12] run tag @s add mobs.holds
scoreboard players set @s mobs.state 0
