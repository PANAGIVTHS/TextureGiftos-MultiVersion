# Two or three of them, like in a bed
function mobs:mandrake/summon
execute positioned ~2.2 ~ ~1 if block ~ ~1 ~ #mobs:open run function mobs:mandrake/summon
execute if predicate {condition:"random_chance",type:"random_chance",chance:0.5} positioned ~-1.6 ~ ~1.9 if block ~ ~1 ~ #mobs:open run function mobs:mandrake/summon
