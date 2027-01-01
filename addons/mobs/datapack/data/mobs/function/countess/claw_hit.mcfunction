function mobs:rig/strike {ahead:1.5,range:2,damage:$COUNTESS_CLAW}
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1 1.2
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12
execute if entity @e[tag=mobs.struck,distance=..12] run effect give @s instant_health 1 0 true
