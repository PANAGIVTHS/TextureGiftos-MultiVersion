# As the place, at it. Whoever is here together has the same one
function mobs:hollow/summon
tag @n[type=mannequin,tag=mobs.hollow,distance=..3] add mobs.new_one
tag @e[type=mannequin,tag=mobs.new_one] add mobs.wild
execute as @a[tag=mobs.asks] at @s run tag @a[distance=..192] add mobs.group
execute as @e[type=mannequin,tag=mobs.new_one] run function mobs:hollow/wild/settle
tag @a[tag=mobs.group] remove mobs.group
tag @e[type=mannequin,tag=mobs.new_one] remove mobs.new_one
