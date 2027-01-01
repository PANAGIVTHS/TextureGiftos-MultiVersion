# Three rows of roots
tag @s add mobs.locked
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 run function mobs:wild/line_start {kind:"of_wood",turn:-22,life:34}
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 run function mobs:wild/line_start {kind:"of_wood",turn:0,life:34}
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 run function mobs:wild/line_start {kind:"of_wood",turn:22,life:34}
playsound minecraft:block.rooted_dirt.break hostile @a ~ ~ ~ 1.6 0.5
