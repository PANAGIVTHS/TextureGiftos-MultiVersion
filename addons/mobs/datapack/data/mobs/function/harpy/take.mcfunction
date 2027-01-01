# As the item: she carries it now, and it falls down when she dies
data modify storage mobs: shiny set from entity @s Item
execute as @n[type=mannequin,tag=mobs.harpy,distance=..5] run function mobs:harpy/carry with storage mobs: shiny
kill @s
