# As a player who clicked on "Go there"
execute store result storage mobs: locate.x int 1 run scoreboard players get @s mobs.find_x
execute store result storage mobs: locate.z int 1 run scoreboard players get @s mobs.find_z
function mobs:locate/go with storage mobs: locate
