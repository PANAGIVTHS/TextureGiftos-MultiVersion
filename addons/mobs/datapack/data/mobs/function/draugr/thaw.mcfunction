# Out of it
tag @s remove mobs.frozen
tag @s remove mobs.silent
function mobs:rig/show
function mobs:rig/labels
attribute @s armor base set $DRAUGR_ARMOR
attribute @s knockback_resistance base set 0.3
kill @e[type=block_display,tag=mobs.ice,distance=..1.5]
playsound minecraft:block.glass.break hostile @a ~ ~ ~ 1.6 0.6
playsound minecraft:entity.stray.ambient hostile @a ~ ~ ~ 1.4 0.5
particle minecraft:block{block_state:"minecraft:ice"} ~ ~1 ~ 0.5 0.8 0.5 0.1 90
particle minecraft:snowflake ~ ~1 ~ 0.5 0.8 0.5 0.08 40
