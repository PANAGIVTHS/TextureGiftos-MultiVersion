# The one that they turn around to
tag @s remove mobs.new_fake
tag @s add mobs.lunges
scoreboard players set @s mobs.wait 46
scoreboard players set @s mobs.rest 0
scoreboard players set @s mobs.low 0
function mobs:hollow/fakes/turn
function mobs:hollow/anim/crawl_idle/play
