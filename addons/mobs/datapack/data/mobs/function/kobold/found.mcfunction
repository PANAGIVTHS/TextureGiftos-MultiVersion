# Something in the rock. It keeps what it finds, and drops it when it dies
execute store result score #find mobs.x run random value 1..10
execute if score #find mobs.x matches 1..3 run function phantom:api/give {item:"minecraft:raw_copper",count:2}
execute if score #find mobs.x matches 4..6 run function phantom:api/give {item:"minecraft:raw_iron",count:1}
execute if score #find mobs.x matches 7..8 run function phantom:api/give {item:"minecraft:coal",count:3}
execute if score #find mobs.x matches 9 run function phantom:api/give {item:"minecraft:raw_gold",count:1}
execute if score #find mobs.x matches 10 run function phantom:api/give {item:"minecraft:lapis_lazuli",count:3}
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^0.9 run particle minecraft:wax_off ~ ~0.8 ~ 0.2 0.2 0.2 1 8
playsound minecraft:block.amethyst_block.chime hostile @a ~ ~ ~ 0.8 1.4
