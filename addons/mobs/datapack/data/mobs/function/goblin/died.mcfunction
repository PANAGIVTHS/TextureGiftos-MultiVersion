execute as @e[type=item_display,tag=mobs.loot,distance=..5] if score @s mobs.id = #id mobs.id at @s run function mobs:goblin/drop
