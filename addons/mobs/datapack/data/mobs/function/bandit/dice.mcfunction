# Two of them, and whose gold it is now
playsound minecraft:block.bone_block.hit hostile @a ~ ~ ~ 0.8 1.6
playsound minecraft:item.bundle.drop_contents hostile @a ~ ~ ~ 0.8 1.2
swing @s mainhand
execute store result score #dice mobs.x run random value 1..6
execute if score #dice mobs.x matches 6 run playsound minecraft:entity.pillager.celebrate hostile @a ~ ~ ~ 1 1.2
execute if score #dice mobs.x matches 6 run particle minecraft:happy_villager ~ ~2 ~ 0.3 0.2 0.3 0 6
execute if score #dice mobs.x matches 1 run playsound minecraft:entity.pillager.ambient hostile @a ~ ~ ~ 1 0.7
execute if score #dice mobs.x matches 1 run particle minecraft:angry_villager ~ ~2 ~ 0.2 0.1 0.2 0 1
