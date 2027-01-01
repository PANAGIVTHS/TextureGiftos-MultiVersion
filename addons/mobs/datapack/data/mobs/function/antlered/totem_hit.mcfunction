# As what was hit
data remove entity @s attack
scoreboard players remove @n[type=item_display,tag=mobs.totem_main] mobs.state 1
playsound minecraft:block.wood.hit hostile @a ~ ~ ~ 1.5 0.6
playsound minecraft:block.bone_block.hit hostile @a ~ ~ ~ 1.2 0.7
particle minecraft:block{block_state:"minecraft:oak_log"} ~ ~1.4 ~ 0.4 0.7 0.4 0.1 30
execute as @n[type=item_display,tag=mobs.totem_main] if score @s mobs.state matches ..0 at @s run return run function mobs:antlered/totem_gone
execute as @n[type=item_display,tag=mobs.totem_main] run function mobs:antlered/totem_shake
