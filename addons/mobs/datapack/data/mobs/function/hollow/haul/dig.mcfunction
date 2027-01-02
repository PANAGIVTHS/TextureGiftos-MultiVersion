kill @e[type=marker,tag=mobs.spot]
kill @e[type=marker,tag=mobs.base]
summon marker ~ ~ ~ {Tags:["mobs.shaft"]}
function mobs:hollow/haul/start
scoreboard players set @s mobs.haul 6
scoreboard players set @s mobs.dug 0
scoreboard players set @s mobs.stroke 0
function mobs:hollow/anim/dig/play
tag @s add mobs.locked
