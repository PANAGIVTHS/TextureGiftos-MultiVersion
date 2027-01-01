function mobs:rig/strike {ahead:3,range:2.6,damage:$KING_SLAM}
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 1.4 0.6
playsound minecraft:item.firecharge.use hostile @a ~ ~ ~ 1.4 0.5
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 run function mobs:king/waves
execute if entity @s[tag=mobs.broken] on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~45 0 run function mobs:king/waves
