execute if entity @s[tag=mobs.image] run return 0
function mobs:rig/strike {ahead:1.4,range:1.7,damage:$MAIDEN_CLAW}
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 0.9 1.3
playsound minecraft:entity.phantom.bite hostile @a ~ ~ ~ 0.7 0.8
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12
