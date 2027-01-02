playsound minecraft:block.bone_block.place hostile @a ~ ~ ~ 1.5 0.6
execute if entity @s[tag=mobs.full] run function mobs:more/heal {by:8,to:75}
particle minecraft:item{item:"minecraft:bone"} ~ ~2.6 ~ 0.5 0.4 0.5 0.06 12
