# Once a second in a skin: whom is it after? Not the one it copied, they would know
scoreboard players operation #as mobs.as = @s mobs.as
execute as @a[gamemode=!creative,gamemode=!spectator,distance=..64] unless score @s mobs.pid = #as mobs.as run tag @s add mobs.model
scoreboard players set #prey mobs.prey 0
scoreboard players operation #prey mobs.prey = @p[tag=mobs.model] mobs.pid
tag @a remove mobs.model
execute if score @s mobs.prey = #prey mobs.prey run return 0
scoreboard players operation @s mobs.prey = #prey mobs.prey
data modify storage mobs: who.key set value "prey"
execute store result storage mobs: who.pid int 1 run scoreboard players get @s mobs.prey
function mobs:skinwalker/know with storage mobs: who
