function mobs:harpy/summon
execute if predicate {condition:"random_chance",type:"random_chance",chance:0.5} positioned ~2 ~ ~1 run function mobs:harpy/summon
