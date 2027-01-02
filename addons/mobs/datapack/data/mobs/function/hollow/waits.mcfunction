# Nobody looks. After a look at it, it is soon somewhere else
scoreboard players remove @s mobs.wait 1
execute if entity @s[tag=mobs.noticed,tag=!mobs.looming] run scoreboard players remove @s mobs.wait 5
execute if score @s mobs.wait matches ..0 run tag @s add mobs.restless
execute unless entity @s[tag=mobs.at_corner] unless entity @s[tag=mobs.at_window] unless entity @s[tag=mobs.at_door] unless entity @s[tag=mobs.looming] unless entity @s[tag=mobs.up] unless entity @s[tag=mobs.at_tree] unless entity @s[tag=mobs.at_light] if score #beat20 mobs.time matches 0 if predicate {condition:"random_chance",type:"random_chance",chance:0.2} run function mobs:hollow/pose
