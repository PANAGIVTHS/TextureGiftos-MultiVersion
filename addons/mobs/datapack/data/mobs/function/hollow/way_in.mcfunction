# They are behind a wall. Is there a window or a door?
function mobs:hollow/nowhere
kill @e[type=marker,tag=mobs.spot]
kill @e[type=marker,tag=mobs.pane]
tag @p[gamemode=!creative,gamemode=!spectator,distance=..48] add mobs.prey
function mobs:hollow/window/look
execute unless entity @e[type=marker,tag=mobs.spot] run function mobs:hollow/find_window
tag @a[tag=mobs.prey] remove mobs.prey
kill @e[type=marker,tag=mobs.been]
execute if entity @e[type=marker,tag=mobs.spot] run tag @s add mobs.has_way
