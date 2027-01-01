# As a new part, near its mob (tag mobs.new_mob)
tag @s remove mobs.new_part
scoreboard players operation @s mobs.id = #next mobs.id
ride @s mount @e[type=mannequin,tag=mobs.new_mob,limit=1]
