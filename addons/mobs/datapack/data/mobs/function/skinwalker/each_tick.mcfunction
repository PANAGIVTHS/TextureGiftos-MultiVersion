execute if score @s mobs.red matches 6 run function mobs:skinwalker/ouch
execute if entity @s[tag=mobs.shaking] run function mobs:skinwalker/shaken
execute if entity @s[tag=mobs.creeping] if score #beat4 mobs.time matches 0 run function mobs:skinwalker/watched
execute if score #beat20 mobs.time matches 0 if entity @s[tag=mobs.disguised] run function mobs:skinwalker/second
execute if score #beat4 mobs.time matches 0 if entity @s[tag=!mobs.disguised] if predicate {condition:"random_chance",type:"random_chance",chance:0.12} run particle minecraft:dust{color:[0.35,0.02,0.03],scale:0.8} ~ ~1.5 ~ 0.3 0.3 0.3 0 2
