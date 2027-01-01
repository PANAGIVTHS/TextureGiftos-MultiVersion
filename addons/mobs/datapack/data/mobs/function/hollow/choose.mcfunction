# Where to next? That place gets a marker with mobs.spot
function mobs:hollow/nowhere
kill @e[type=marker,tag=mobs.spot]
kill @e[type=marker,tag=mobs.pane]
tag @p[gamemode=!creative,gamemode=!spectator,distance=..64] add mobs.prey
# They are in a house, and it is not: to the nearest window
scoreboard players set #in mobs.x 0
scoreboard players set #i_am_in mobs.x 0
execute at @a[tag=mobs.prey] store result score #in mobs.x run function mobs:hollow/roof
execute store result score #i_am_in mobs.x run function mobs:hollow/roof
execute if score #in mobs.x matches 1 if score #i_am_in mobs.x matches 0 if score @s mobs.near matches 7.. run function mobs:hollow/find_window
# Near enough: right behind them
execute unless entity @e[type=marker,tag=mobs.spot] if score @s mobs.near matches ..5 at @a[tag=mobs.prey] rotated ~ 0 positioned ^ ^ ^-2.4 if block ~ ~ ~ #mobs:open unless block ~ ~-1 ~ #mobs:open run summon marker ~ ~ ~ {Tags:["mobs.spot","mobs.behind"]}
execute if entity @e[type=marker,tag=mobs.behind] run tag @s add mobs.looming
# Or somewhere they do not look
scoreboard players set #tries mobs.x 14
execute unless entity @e[type=marker,tag=mobs.spot] run function mobs:hollow/around
execute unless entity @e[type=marker,tag=mobs.spot] run summon marker ~ ~ ~ {Tags:["mobs.spot"]}
tag @a[tag=mobs.prey] remove mobs.prey
