# It did not get there in time. If it was not because somebody looked, it stays where it is
execute if entity @s[tag=mobs.watched] run return 0
scoreboard players add @s mobs.state 1
execute unless score @s mobs.state matches 4.. run return 0
execute unless entity @s[tag=mobs.up] run function mobs:hollow/nowhere
function mobs:hollow/arrive
