# They are still there. Now it has had enough
tag @s remove mobs.busy
tag @s remove mobs.locked
execute if score @s mobs.hides matches $HOLLOW_PATIENCE.. run tag @s add mobs.angry
