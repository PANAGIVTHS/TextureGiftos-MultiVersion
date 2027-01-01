# For some minutes it is just a tree, unless somebody hurts it
kill @e[type=mannequin,tag=mobs.corpse,distance=..24]
tag @s remove mobs.fed
tag @s remove mobs.again
tag @s remove mobs.drags
scoreboard players set @s mobs.full $HOLLOW_FULL
effect give @s regeneration 30 1 true
