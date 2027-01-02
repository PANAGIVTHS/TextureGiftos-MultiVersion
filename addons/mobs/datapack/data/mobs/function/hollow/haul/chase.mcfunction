# Every second while it hunts. Whoever it hunts is higher up, and it has not got anywhere for a second: then it climbs, if there
# is a wall towards them. Out of a pit, up a ledge or a cliff
execute store result score #x mobs.x run data get entity @s Pos[0] 10
execute store result score #z mobs.x run data get entity @s Pos[2] 10
scoreboard players operation #x0 mobs.x = #x mobs.x
scoreboard players operation #z0 mobs.x = #z mobs.x
scoreboard players operation #x0 mobs.x -= @s mobs.was_x
scoreboard players operation #z0 mobs.x -= @s mobs.was_z
scoreboard players operation @s mobs.was_x = #x mobs.x
scoreboard players operation @s mobs.was_z = #z mobs.x
tag @s remove mobs.in_shaft
execute positioned ~-3 ~2 ~-3 if entity @e[type=marker,tag=mobs.shaft,dx=5,dy=20,dz=5] run tag @s add mobs.in_shaft
# Not out of a window, and not with somebody in its hands
execute if entity @s[tag=mobs.climbing] run return 0
execute if entity @s[tag=mobs.held] run return 0
# First it screams
execute if score @s mobs.state matches ..45 run return 0
execute unless score #x0 mobs.x matches -12..12 run return 0
execute unless score #z0 mobs.x matches -12..12 run return 0
# At least two blocks higher, and not in a house
execute store result score #high_up mobs.x run data get entity @p[gamemode=!creative,gamemode=!spectator,distance=..64] Pos[1]
execute store result score #mine mobs.x run data get entity @s Pos[1]
execute unless entity @p[gamemode=!creative,gamemode=!spectator,distance=..64] run return 0
scoreboard players operation #high_up mobs.x -= #mine mobs.x
execute unless score #high_up mobs.x matches 2.. run return 0
scoreboard players set #in mobs.x 0
execute at @p[gamemode=!creative,gamemode=!spectator,distance=..64] store result score #in mobs.x run function mobs:hollow/roof
execute if score #in mobs.x matches 1 if entity @s[tag=!mobs.in_shaft] run return 0
# On a pillar: that has its own way up
scoreboard players set #hide mobs.x 0
execute as @p[gamemode=!creative,gamemode=!spectator,distance=..64] at @s run function mobs:hollow/hide/how
execute if score #hide mobs.x matches 1 if entity @s[tag=!mobs.in_shaft] run return 0
tag @s remove mobs.trapped
# Only a wall that leads towards them
scoreboard players set #chase mobs.x 1
kill @e[type=marker,tag=mobs.to_them]
execute align xyz positioned ~0.5 ~ ~0.5 facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..64] feet rotated ~ 0 run summon marker ^ ^ ^1 {Tags:["mobs.to_them"]}
function mobs:hollow/haul/out
kill @e[type=marker,tag=mobs.to_them]
