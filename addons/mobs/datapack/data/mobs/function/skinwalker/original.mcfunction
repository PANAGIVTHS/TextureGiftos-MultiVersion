# Once a second in a skin: does the one it copied see it? They must not. mobs.caught is 2 and more while they do
execute if entity @s[tag=mobs.errand] run return run scoreboard players set @s mobs.caught 0
scoreboard players set #eye mobs.x 0
scoreboard players operation #as mobs.as = @s mobs.as
execute positioned ~ ~1.5 ~ as @a[distance=..64,gamemode=!spectator] if score @s mobs.pid = #as mobs.as run function mobs:skinwalker/eyes
execute if score #eye mobs.x matches 0 if score @s mobs.caught matches 1.. run scoreboard players remove @s mobs.caught 1
execute if score #eye mobs.x matches 0 run return 0
scoreboard players add @s mobs.caught 2
execute if score @s mobs.caught matches 5.. run scoreboard players set @s mobs.caught 4
# Seen for too long, and close: then it does not need this face any more
scoreboard players add @s mobs.exposed 1
execute if score @s mobs.exposed matches 10.. if entity @a[gamemode=!creative,gamemode=!spectator,distance=..14] run scoreboard players set @s mobs.rest 1
