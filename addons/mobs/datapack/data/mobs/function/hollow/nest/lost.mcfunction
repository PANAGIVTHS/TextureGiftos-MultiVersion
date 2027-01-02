# Its home is higher up: maybe it can climb there
execute if entity @s[tag=!mobs.up] positioned ~-32 ~2 ~-32 if entity @e[type=marker,tag=mobs.spot,dx=63,dy=40,dz=63] run tag @s add mobs.trapped
# On its way home for a while. If nobody sees it, and nobody is near, it is simply there
execute if entity @a[gamemode=!spectator,distance=..20] run return 0
execute if entity @e[type=marker,tag=mobs.spot,distance=..1.6] run return 0
scoreboard players set #eye mobs.x 0
execute positioned ~ ~2.5 ~ as @a[distance=..64,gamemode=!spectator] run function mobs:hollow/eyes
execute if score #eye mobs.x matches 1.. run return 0
execute at @e[type=marker,tag=mobs.spot,limit=1] if entity @a[gamemode=!spectator,distance=..20] run return 0
execute if entity @e[type=marker,tag=mobs.spot] run function mobs:hollow/to_the_spot
