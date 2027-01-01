execute if entity @s[tag=mobs.gone] if score #beat4 mobs.time matches 0 run particle minecraft:dust{color:[0.25,0.1,0.4],scale:0.7} ~ ~0.1 ~ 0.2 0.05 0.2 0 2
# One blow in three hits only smoke
execute if score #hurt mobs.hurt matches 9 if entity @s[tag=!mobs.gone] if predicate {condition:"random_chance",type:"random_chance",chance:0.33} run function mobs:assassin/dodge
