# It is not part of a living one
tag @s remove mobs.lead
tag @s remove mobs.part
scoreboard players set @s mobs.id 0
# Just bright enough to be seen in the darkness
data merge entity @s {brightness:{sky:3,block:13}}
