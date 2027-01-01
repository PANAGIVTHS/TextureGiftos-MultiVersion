function mobs:rig/strike {ahead:1.8,range:1.8,damage:$GHOUL_SPEW}
execute if entity @e[tag=mobs.struck,distance=..12] run effect give @e[tag=mobs.struck,distance=..12] nausea 5 0 true
playsound minecraft:entity.llama.spit hostile @a ~ ~ ~ 1.2 0.6
playsound minecraft:entity.slime.squish hostile @a ~ ~ ~ 1 0.5
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1.2 run particle minecraft:item_slime ~ ~1.2 ~ 0.4 0.3 0.4 0.1 24
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1.7 run function mobs:zones/start {kind:"pool",life:110}
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^2.7 run function mobs:zones/start {kind:"pool",life:110}
