# The first look at a mob. Its ID is kept, because a dead mob can only be found by ID.
execute unless data entity @s Health run return run tag @s add damage_numbers.ignored
function damage_numbers:remember
execute store result score @s damage_numbers.group run random value 0..9
tag @s add damage_numbers.this
execute summon minecraft:text_display run function damage_numbers:read_id
tag @s remove damage_numbers.this
