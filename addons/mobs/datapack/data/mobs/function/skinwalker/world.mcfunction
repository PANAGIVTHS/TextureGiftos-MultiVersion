# Every tick. Remembers what everyone looks like who was ever here, so that it can come as somebody who is not around
execute as @a[scores={mobs.licked=1..}] at @s run function mobs:skinwalker/licked
execute unless score #beat20 mobs.time matches 0 run return 0
execute as @a[tag=!mobs.known] run function mobs:skinwalker/people/new
scoreboard players add #minute mobs.pid 1
execute if score #minute mobs.pid matches 60.. as @a[gamemode=!spectator] at @s run function mobs:skinwalker/people/keep
execute if score #minute mobs.pid matches 60.. run scoreboard players set #minute mobs.pid 0
