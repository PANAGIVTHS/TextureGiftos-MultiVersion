scoreboard players add #up mobs.x 1
execute if score #up mobs.x matches 15.. run return 0
execute unless block ~ ~1 ~ #mobs:open if score #up mobs.x matches ..5 run return 0
execute if block ~ ~1 ~ #mobs:open positioned ~ ~1 ~ run return run function mobs:hollow/up/ceiling_on
# It is 4 blocks long. It goes there from the floor below
scoreboard players set #fall mobs.x 0
function mobs:hollow/floor {most:15}
scoreboard players operation #up mobs.x = #fall mobs.x
scoreboard players remove #up mobs.x 3
tag @n[type=marker,tag=mobs.spot] add mobs.overhead
