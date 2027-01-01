# As a player who is here now: nobody can come as them unseen
execute store result storage mobs: who.pid int 1 run scoreboard players get @s mobs.pid
function mobs:skinwalker/people/leave_out with storage mobs: who
