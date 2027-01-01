function mobs:rig/strike {ahead:1.5,range:2,damage:$SCARECROW_REAP}
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1 0.7
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 run particle minecraft:sweep_attack ~ ~1.2 ~ 0.3 0.2 0.3 0 2
