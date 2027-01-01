# As whoever is caught in a web, at it
scoreboard players remove @s mobs.webbed 1
execute if score #beat4 mobs.time matches 0 run particle minecraft:item_cobweb ~ ~0.6 ~ 0.3 0.4 0.3 0.01 5
