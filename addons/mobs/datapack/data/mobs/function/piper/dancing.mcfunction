# As whoever has to dance, at them
scoreboard players remove @s mobs.dancing 1
execute unless entity @e[type=mannequin,tag=mobs.piper,distance=..20] run return run scoreboard players set @s mobs.dancing 0
rotate @s ~8 ~
execute if score #beat4 mobs.time matches 0 run particle minecraft:note ~ ~2.1 ~ 0.3 0.1 0.3 1 1
execute if score #beat20 mobs.time matches 0 run effect give @s levitation 1 2 true
execute store result score #hop mobs.x run scoreboard players get @s mobs.dancing
scoreboard players operation #hop mobs.x %= #8 mobs.time
execute if score #hop mobs.x matches 0 run effect clear @s levitation
effect give @s weakness 1 1 true
