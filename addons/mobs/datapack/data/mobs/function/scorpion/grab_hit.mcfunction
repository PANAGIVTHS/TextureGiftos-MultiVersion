# The pincers do not let go for a second
function mobs:rig/strike {ahead:1.5,range:1.6,damage:$SCORPION_GRAB}
playsound minecraft:block.iron_trapdoor.close hostile @a ~ ~ ~ 1 1.4
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12
scoreboard players set @e[tag=mobs.struck,distance=..12] mobs.snared 22
execute as @e[tag=mobs.struck,distance=..12] run function mobs:wild/hold_fast
execute if entity @e[tag=mobs.struck,distance=..12] run tag @s add mobs.gripping
