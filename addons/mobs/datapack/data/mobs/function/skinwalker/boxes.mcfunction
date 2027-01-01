# The cubes that take its hits. Macro: {chest,legs}: how big. They have to fit into a player while it looks like one
scoreboard players operation #id mobs.id = @s mobs.id
$execute as @e[type=magma_cube,tag=mobs.box_chest,distance=..12] if score @s mobs.id = #id mobs.id run attribute @s scale base set $(chest)
$execute as @e[type=magma_cube,tag=mobs.box_legs,distance=..12] if score @s mobs.id = #id mobs.id run attribute @s scale base set $(legs)
