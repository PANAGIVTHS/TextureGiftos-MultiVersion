# Gone. Now she is behind you
execute unless entity @p[gamemode=!creative,gamemode=!spectator,distance=..24] run return run function mobs:more/hop_away {far:6}
scoreboard players operation #new mobs.id = @s phantom.id
summon marker ~ ~ ~ {Tags:["mobs.there"]}
execute at @p[gamemode=!creative,gamemode=!spectator,distance=..24] rotated ~ 0 positioned ^ ^ ^-2.5 if block ~ ~0.2 ~ #mobs:open if block ~ ~1.2 ~ #mobs:open unless block ~ ~-0.5 ~ #mobs:open run tp @n[type=marker,tag=mobs.there] ~ ~ ~
execute as @n[type=marker,tag=mobs.there] at @s run function mobs:more/go_there
kill @e[type=marker,tag=mobs.there]
