# Every tick: everything of them that is not a mob
execute as @e[type=item_display,tag=mobs.lobbed] at @s run function mobs:wild/lobbed
execute as @e[type=item_display,tag=mobs.fused] at @s run function mobs:kobold/fuse
execute as @e[type=marker,tag=mobs.root_at] at @s run function mobs:wild/root_at
execute as @e[type=marker,tag=mobs.spike_line] at @s run function mobs:wild/line
execute as @e[type=marker,tag=mobs.blood] at @s run function mobs:countess/pool
execute as @e[type=marker,tag=mobs.murder] at @s run function mobs:antlered/murder
execute as @e[type=item_display,tag=mobs.crow] at @s run function mobs:antlered/crow
execute as @e[type=interaction,tag=mobs.totem_touch] if data entity @s attack at @s run function mobs:antlered/totem_hit
execute as @e[type=item_display,tag=mobs.orbiting] at @s run function mobs:colossus/orbit
execute as @e[type=marker,tag=mobs.ring] at @s run function mobs:colossus/ring
execute as @e[type=block_display,tag=mobs.debris] run scoreboard players remove @s mobs.time 1
kill @e[type=block_display,tag=mobs.debris,scores={mobs.time=..0}]
execute as @e[scores={mobs.snared=1..}] at @s run function mobs:wild/snared
execute as @e[scores={mobs.toad=1..}] at @s run function mobs:hag/toad
execute as @e[scores={mobs.charmed=1..}] at @s run function mobs:countess/charmed
execute as @e[scores={mobs.dancing=1..}] at @s run function mobs:piper/dancing
execute if score #beat20 mobs.time matches 0 run function mobs:wild/second
