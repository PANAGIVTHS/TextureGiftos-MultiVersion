# A moment of darkness, and the room is empty
effect give @a[distance=..12,gamemode=!creative,gamemode=!spectator] blindness 3 0 true
playsound minecraft:entity.allay.death hostile @a[distance=..16] ~ ~ ~ 1 0.5
tag @s remove mobs.woke
scoreboard players set @s mobs.near 18
tag @p[gamemode=!creative,gamemode=!spectator,distance=..64] add mobs.prey
function mobs:hollow/nowhere
function mobs:hollow/thaw
kill @e[type=marker,tag=mobs.spot]
scoreboard players set #tries mobs.x 20
function mobs:hollow/around
tag @a[tag=mobs.prey] remove mobs.prey
execute if entity @e[type=marker,tag=mobs.spot] run function mobs:hollow/to_the_spot
kill @e[type=marker,tag=mobs.spot]
tag @s add mobs.arrived
tag @s add mobs.restless
function mobs:hollow/pose
