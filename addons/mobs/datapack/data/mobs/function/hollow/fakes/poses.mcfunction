tag @s remove mobs.new_fake
scoreboard players set @s mobs.wait 90
scoreboard players set @s mobs.rest 0
scoreboard players set @s mobs.low 0
execute unless block ~ ~1.3 ~ #mobs:open run scoreboard players set @s mobs.low 1
execute unless block ~ ~2.3 ~ #mobs:open run scoreboard players set @s mobs.low 1
function mobs:hollow/fakes/turn
function mobs:hollow/pose
