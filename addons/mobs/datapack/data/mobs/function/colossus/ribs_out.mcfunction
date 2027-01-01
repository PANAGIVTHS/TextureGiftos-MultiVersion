# Six ribs turn around it, and then fly off
playsound minecraft:block.bone_block.break hostile @a ~ ~ ~ 1.6 0.5
playsound minecraft:entity.evoker.cast_spell hostile @a ~ ~ ~ 1.2 0.6
execute if entity @e[type=item_display,tag=mobs.orbiting,distance=..12] run return 0
execute rotated 0 0 run function mobs:colossus/rib
execute rotated 60 0 run function mobs:colossus/rib
execute rotated 120 0 run function mobs:colossus/rib
execute rotated 180 0 run function mobs:colossus/rib
execute rotated 240 0 run function mobs:colossus/rib
execute rotated 300 0 run function mobs:colossus/rib
