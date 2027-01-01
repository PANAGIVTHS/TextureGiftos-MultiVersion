# While it creeps up on somebody, 5 times a second: do they look?
scoreboard players set #eye mobs.x 0
execute positioned ~ ~1.5 ~ as @a[distance=..32,gamemode=!spectator] run function mobs:skinwalker/eyes
scoreboard players operation @s mobs.near = #eye mobs.x
