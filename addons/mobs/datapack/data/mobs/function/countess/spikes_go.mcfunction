# Lines of spikes. Step between them
tag @s add mobs.locked
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 run function mobs:wild/line_start {kind:"of_blood",turn:0,life:34}
execute if entity @s[tag=mobs.broken] run function mobs:countess/more_spikes
playsound minecraft:entity.evoker.cast_spell hostile @a ~ ~ ~ 1.4 0.7
