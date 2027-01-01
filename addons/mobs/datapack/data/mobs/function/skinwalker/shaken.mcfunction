# Each tick, while there is no room for both in that skin
scoreboard players operation #t mobs.x = @s mobs.time
scoreboard players operation #t mobs.x %= #4 mobs.time
execute if score #t mobs.x matches 0 run data modify entity @s pose set value "crouching"
execute if score #t mobs.x matches 2 run data modify entity @s pose set value "standing"
execute if score #t mobs.x matches 0 run rotate @s ~24 -35
execute if score #t mobs.x matches 2 run rotate @s ~-24 40
execute if score #t mobs.x matches 1 if predicate {condition:"random_chance",type:"random_chance",chance:0.4} run playsound minecraft:block.bone_block.break hostile @a ~ ~ ~ 0.9 0.8
