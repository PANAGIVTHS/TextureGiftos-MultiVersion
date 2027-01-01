# In the second half she does not touch the ground any more
execute unless entity @s[tag=mobs.broken] run return 0
execute if score @s mobs.gait matches 2 run return run scoreboard players set @s mobs.gait 4
execute if score @s mobs.gait matches 0..1 run scoreboard players set @s mobs.gait 3
