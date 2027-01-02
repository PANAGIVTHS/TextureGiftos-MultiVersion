# At the foot of a wall, turned to it. #high: how high it is, 0 = there is none, -1 = it goes up to the ceiling
scoreboard players set #high mobs.x 0
execute if block ^ ^ ^1 #mobs:open run return 0
function mobs:hollow/haul/measure_on
