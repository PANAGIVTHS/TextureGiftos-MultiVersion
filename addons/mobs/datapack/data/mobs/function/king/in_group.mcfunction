tag @s add mobs.group
scoreboard players set @s mobs.near 10
# Took too long, or cannot: someone else
execute if entity @s[tag=mobs.turn] run scoreboard players remove @s mobs.low 4
execute if entity @s[tag=mobs.turn,scores={mobs.low=..0}] run scoreboard players set @s mobs.rest 30
execute if entity @s[tag=mobs.turn,scores={mobs.low=..0}] run tag @s remove mobs.turn
execute if entity @s[tag=mobs.stunned] run tag @s remove mobs.turn
