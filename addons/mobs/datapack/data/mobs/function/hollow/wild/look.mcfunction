# A place beside a tree that nobody can see yet. Tries several
scoreboard players remove #tries mobs.x 1
summon marker ~ ~ ~ {Tags:["mobs.den"]}
execute store result score #top mobs.x run data get entity @s Pos[1]
scoreboard players add #top mobs.x 24
execute store result storage mobs: place.top int 1 run scoreboard players get #top mobs.x
function mobs:hollow/wild/spread with storage mobs: place
scoreboard players set #good mobs.x 0
execute as @e[type=marker,tag=mobs.den] at @s run function mobs:hollow/wild/check
execute if score #good mobs.x matches 1 as @e[type=marker,tag=mobs.den] at @s run function mobs:hollow/wild/come
kill @e[type=marker,tag=mobs.den]
execute if score #good mobs.x matches 0 if score #tries mobs.x matches 1.. run function mobs:hollow/wild/look
