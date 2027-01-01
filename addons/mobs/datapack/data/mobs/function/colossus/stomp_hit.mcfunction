# A wave runs over the ground. Jump
function mobs:rig/quake {range:2.6,damage:$COLOSSUS_STOMP}
playsound minecraft:item.mace.smash_ground_heavy hostile @a ~ ~ ~ 2 0.4
particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~0.1 ~ 1.2 0.1 1.2 0.1 80
summon marker ~ ~ ~ {Tags:["mobs.ring"]}
scoreboard players set @e[type=marker,tag=mobs.ring,distance=..1] mobs.time 0
