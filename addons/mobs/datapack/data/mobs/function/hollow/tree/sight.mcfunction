scoreboard players set #ray mobs.x 60
scoreboard players set #free mobs.x 0
scoreboard players set #leaves mobs.x 0
execute facing entity @s eyes run function mobs:hollow/tree/ray
execute if score #free mobs.x matches 1 run scoreboard players set #sight mobs.x 1
# That direction is used up
scoreboard players set #ray mobs.x 0
