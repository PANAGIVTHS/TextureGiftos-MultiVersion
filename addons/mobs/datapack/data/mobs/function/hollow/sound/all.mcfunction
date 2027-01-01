# Once a second while it follows somebody
execute if score @s mobs.slept matches 1.. run scoreboard players remove @s mobs.slept 20
execute unless entity @s[tag=mobs.watched] if entity @s[tag=mobs.posing] if entity @a[gamemode=!creative,gamemode=!spectator,distance=10..36] if predicate {condition:"random_chance",type:"random_chance",chance:0.03} run function mobs:hollow/sound/voice
execute if predicate {condition:"random_chance",type:"random_chance",chance:0.08} if entity @e[type=#mobs:pets,distance=..18] run function mobs:hollow/sound/pets
# It walks behind them for a while, then it is quiet again
execute if predicate {condition:"random_chance",type:"random_chance",chance:0.08} run return run tag @s remove mobs.echoes
execute if score @s mobs.near matches ..14 if predicate {condition:"random_chance",type:"random_chance",chance:0.04} run tag @s add mobs.echoes
