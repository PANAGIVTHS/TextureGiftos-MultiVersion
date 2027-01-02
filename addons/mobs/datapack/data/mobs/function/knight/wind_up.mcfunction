# As the body: the sword goes up and glints, and 10 ticks later it lands. That glint is the sign for a parry
execute if entity @s[tag=mobs.stunned] run return 0
scoreboard players set @s mobs.state 10
data modify entity @s equipment.mainhand.components."minecraft:item_model" set value "mobs:knight_sword_up"
data modify entity @s equipment.mainhand.components."minecraft:enchantment_glint_override" set value true
execute rotated as @s rotated ~ 0 positioned ^-0.45 ^2.3 ^0.2 run particle minecraft:electric_spark ~ ~ ~ 0.05 0.25 0.05 0.15 14
playsound minecraft:block.amethyst_block.hit hostile @a ~ ~ ~ 1.2 1.9
playsound minecraft:item.trident.return hostile @a ~ ~ ~ 0.7 2
