# As it: where does it have to stand? A marker with mobs.spot: beside the pillar, or on the ground above them
kill @e[type=marker,tag=mobs.spot]
scoreboard players set #hide mobs.x 0
execute as @p[gamemode=!creative,gamemode=!spectator,distance=..64] at @s run function mobs:hollow/hide/how
execute if score #hide mobs.x matches 1 at @p[gamemode=!creative,gamemode=!spectator,distance=..64] run function mobs:hollow/hide/foot
execute if score #hide mobs.x matches 2 run function mobs:hollow/hide/above
