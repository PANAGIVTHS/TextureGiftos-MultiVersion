# As a mob of an arena or a camp with nobody around, at it: it waits there again when somebody comes back
execute store result storage mobs: site.id int 1 run scoreboard players get @s mobs.site
function mobs:site/left_id with storage mobs: site
function mobs:despawn/away
