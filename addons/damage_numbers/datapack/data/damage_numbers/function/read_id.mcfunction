# The game writes the ID of a mob into the text that shows its name
data modify entity @s text set value {"selector": "@e[tag=damage_numbers.this,limit=1]"}
data modify storage damage_numbers: mobs append value {}
data modify storage damage_numbers: mobs[-1].id set from entity @s text.insertion
kill @s
