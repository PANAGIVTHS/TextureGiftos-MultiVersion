# As a player who is here for the first time: gets a number, as a score and as a tag that scripts can look for
scoreboard players add #last mobs.pid 1
scoreboard players operation @s mobs.pid = #last mobs.pid
tag @s add mobs.known
execute store result storage mobs: who.pid int 1 run scoreboard players get @s mobs.pid
function mobs:skinwalker/people/name with storage mobs: who
execute at @s run function mobs:skinwalker/people/keep
