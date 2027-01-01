# As a mob: stands behind the nearest player now, if there is room
scoreboard players operation #new mobs.id = @s phantom.id
summon marker ~ ~ ~ {Tags:["mobs.there"]}
execute at @p[gamemode=!creative,gamemode=!spectator,distance=..32] rotated ~ 0 positioned ^ ^ ^-3 if block ~ ~0.2 ~ #mobs:open if block ~ ~1.2 ~ #mobs:open unless block ~ ~-0.5 ~ #mobs:open run tp @n[type=marker,tag=mobs.there] ~ ~ ~
execute as @n[type=marker,tag=mobs.there] at @s run function mobs:more/go_there
kill @e[type=marker,tag=mobs.there]
