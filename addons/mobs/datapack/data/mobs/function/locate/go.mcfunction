# As a player. Macro: {x,z}. High up first, until the land below is there, see locate/land
execute unless entity @s[type=player] run return 0
tag @s add mobs.lands
scoreboard players set @s mobs.find_x 8
effect give @s slow_falling 20 0 true
$execute in minecraft:overworld positioned $(x).5 300 $(z).5 positioned ~16 ~ ~16 run tp @s ~ ~ ~
