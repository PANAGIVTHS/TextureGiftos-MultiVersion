execute if predicate {condition:"random_chance",type:"random_chance",chance:0.5} run function mobs:dusk/goal
execute unless entity @e[type=marker,tag=mobs.goal] run function mobs:dusk/goal_ahead
function mobs:dusk/arrow {way:0,lift:-1,damage:$DUSK_SHOT}
execute if entity @s[tag=mobs.broken] run function mobs:dusk/arrow {way:7,lift:-1,damage:$DUSK_SNAP}
execute if entity @s[tag=mobs.broken] run function mobs:dusk/arrow {way:-7,lift:-1,damage:$DUSK_SNAP}
kill @e[type=marker,tag=mobs.goal]
