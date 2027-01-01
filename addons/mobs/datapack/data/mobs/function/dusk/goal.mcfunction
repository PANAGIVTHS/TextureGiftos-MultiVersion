# As the body, at it: the next arrow goes to where they are, at their chest
kill @e[type=marker,tag=mobs.goal]
execute as @p[gamemode=!creative,gamemode=!spectator,distance=..64] at @s anchored eyes positioned ^ ^ ^ run summon marker ~ ~-0.55 ~ {Tags:["mobs.goal"]}
