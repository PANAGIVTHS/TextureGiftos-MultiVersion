# In your face
function mobs:rig/strike {ahead:0.6,range:1.6,damage:$HAND_GRIP}
execute if entity @e[tag=mobs.struck,distance=..12] run effect give @e[tag=mobs.struck,distance=..12] blindness 2 0 true
execute if entity @e[tag=mobs.struck,distance=..12] run effect give @e[tag=mobs.struck,distance=..12] slowness 2 1 true
playsound minecraft:entity.player.hurt_sweet_berry_bush hostile @a ~ ~ ~ 0.9 0.7
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12
