# 10 ticks before his thrust lands. The only blow of his that can be parried
playsound minecraft:block.amethyst_block.hit hostile @a ~ ~ ~ 1.6 1.5
playsound minecraft:item.trident.return hostile @a ~ ~ ~ 1.2 1.7
execute on passengers if entity @s[tag=mobs.is_sword2] run data modify entity @s item.components."minecraft:enchantment_glint_override" set value true
execute on passengers if entity @s[tag=mobs.is_sword] run data modify entity @s item.components."minecraft:enchantment_glint_override" set value true
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^-0.8 ^0.4 ^1.2 run particle minecraft:electric_spark ~ ~ ~ 0.25 0.25 0.25 0.2 30
