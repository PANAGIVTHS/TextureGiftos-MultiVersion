# As the king, at him: only two attack at a time. Himself, when someone is close to him, and one knight. Otherwise two knights
execute as @e[type=mannequin,tag=mobs.knight,distance=..48] run function mobs:king/in_group
scoreboard players set #free mobs.x 2
execute if entity @a[gamemode=!creative,gamemode=!spectator,distance=..6.5] run scoreboard players set #free mobs.x 1
execute if entity @s[tag=mobs.busy] run scoreboard players set #free mobs.x 1
execute store result score #turns mobs.x if entity @e[type=mannequin,tag=mobs.turn,distance=..48]
scoreboard players operation #free mobs.x -= #turns mobs.x
# One too many: whoever has not raised its sword yet steps back
execute if score #free mobs.x matches ..-1 as @e[type=mannequin,tag=mobs.turn,distance=..48,sort=furthest] unless score @s mobs.state matches 1.. run return run tag @s remove mobs.turn
execute if score #free mobs.x matches 1.. at @p[gamemode=!creative,gamemode=!spectator,distance=..48] as @e[type=mannequin,tag=mobs.group,tag=!mobs.turn,tag=!mobs.stunned,distance=..24,sort=nearest] unless score @s mobs.rest matches 1.. run return run function mobs:king/your_turn
