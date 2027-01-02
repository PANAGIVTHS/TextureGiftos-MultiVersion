# Macro: {x,tag}. A corner. It has to see them from there, and they must not see it before it leans out
execute if entity @e[type=marker,tag=mobs.been_corner,distance=..2.5] run return fail
execute if entity @a[gamemode=!creative,gamemode=!spectator,distance=..4.5] run return fail
execute unless entity @a[tag=mobs.prey,distance=..44] run return fail
execute unless block ~ ~1 ~ #mobs:open run return fail
execute unless block ~ ~2 ~ #mobs:open run return fail
scoreboard players set #ray mobs.x 110
scoreboard players set #free mobs.x 0
$execute positioned ^$(x) ^2 ^0.4 as @a[tag=mobs.prey,limit=1] facing entity @s eyes run function mobs:hollow/ray
execute if score #free mobs.x matches 0 run return fail
scoreboard players set #ray mobs.x 110
scoreboard players set #free mobs.x 0
execute positioned ~ ~1.6 ~ as @a[tag=mobs.prey,limit=1] facing entity @s eyes run function mobs:hollow/ray
execute if score #free mobs.x matches 1 run return fail
$summon marker ~ ~ ~ {Tags:["mobs.spot","$(tag)"]}
return 1
