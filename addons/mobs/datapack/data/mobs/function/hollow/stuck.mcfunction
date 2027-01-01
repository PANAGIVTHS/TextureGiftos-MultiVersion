# It did not get there in time. If it was not because somebody looked, it stays where it is
execute if entity @s[tag=mobs.watched] run return 0
scoreboard players add @s mobs.state 1
execute if score @s mobs.state matches 4.. run tag @s remove mobs.at_window
execute if score @s mobs.state matches 4.. run tag @s remove mobs.at_door
execute if score @s mobs.state matches 4.. run tag @s remove mobs.looming
execute if score @s mobs.state matches 4.. run function mobs:hollow/arrive
