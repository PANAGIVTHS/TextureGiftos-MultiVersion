# As a place where a mob stands. maybe: every second time. pack: all of these, or none
execute if entity @s[tag=mobs.maybe] unless predicate {condition:"random_chance",type:"random_chance",chance:0.5} run return 0
execute if entity @s[tag=mobs.pack] if score #pack mobs.x matches 0 run return 0
function mobs:site/stand
