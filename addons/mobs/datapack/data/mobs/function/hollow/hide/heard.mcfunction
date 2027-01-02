kill @e[type=marker,tag=mobs.heard]
execute at @p[gamemode=!creative,gamemode=!spectator,distance=..64] run summon marker ~ ~ ~ {Tags:["mobs.heard"]}
