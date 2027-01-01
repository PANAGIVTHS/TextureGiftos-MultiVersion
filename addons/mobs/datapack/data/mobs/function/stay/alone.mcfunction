# As one half of a mob, at it. If all around is loaded, the other half is really gone. Otherwise it waits
execute if loaded ~16 ~ ~ if loaded ~-16 ~ ~ if loaded ~ ~ ~16 if loaded ~ ~ ~-16 run return 0
scoreboard players set @s phantom.lost 20
