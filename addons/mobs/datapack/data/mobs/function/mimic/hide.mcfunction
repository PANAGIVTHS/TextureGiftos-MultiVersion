# Somebody opens it, or hits it
scoreboard players operation #id mobs.id = @s mobs.id
scoreboard players set #touched mobs.x 0
execute as @e[type=interaction,tag=mobs.lid,distance=..2] if score @s mobs.id = #id mobs.id if data entity @s interaction run scoreboard players set #touched mobs.x 1
execute as @e[type=interaction,tag=mobs.lid,distance=..2] if score @s mobs.id = #id mobs.id if data entity @s attack run scoreboard players set #touched mobs.x 1
execute if score #hurt mobs.hurt matches 1.. run scoreboard players set #touched mobs.x 1
execute if score #touched mobs.x matches 1 run return run function mobs:mimic/reveal
execute if score #beat20 mobs.time matches 0 if predicate {condition:"random_chance",type:"random_chance",chance:0.04} run function mobs:mimic/anim/peek/play
execute unless entity @s[tag=mobs.busy] run function mobs:mimic/anim/shut/play
tag @s add mobs.locked
