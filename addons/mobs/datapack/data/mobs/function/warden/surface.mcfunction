# At the feet of whoever he hunts
execute at @p[gamemode=!creative,gamemode=!spectator,distance=..40] run summon marker ~ ~ ~ {Tags:["mobs.there"]}
scoreboard players operation #new mobs.id = @s phantom.id
execute as @n[type=marker,tag=mobs.there] at @s if block ~ ~1 ~ #mobs:open unless block ~ ~-0.5 ~ #mobs:open run function mobs:more/go_there
kill @e[type=marker,tag=mobs.there]
