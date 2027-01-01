# As the place where they come down, at it
scoreboard players remove @s mobs.time 1
execute if score @s mobs.time matches ..0 run return run kill @s
execute if score #beat4 mobs.time matches 0 run function mobs:dusk/sky/ring
execute if score @s mobs.time matches 32 run playsound minecraft:block.amethyst_block.resonate hostile @a ~ ~ ~ 2 0.5
execute if score @s mobs.time matches ..30 run particle minecraft:end_rod ~ ~5 ~ 1.5 2 1.5 0 6
execute if score @s mobs.time matches ..30 run particle minecraft:dust{color:[0.7,0.35,1.0],scale:1.2} ~ ~2.5 ~ 1.4 1.5 1.4 0 14
execute if score @s mobs.time matches 26 run function mobs:dusk/sky/lands
execute if score @s mobs.time matches 15 run function mobs:dusk/sky/lands
execute if score @s mobs.time matches 4 run function mobs:dusk/sky/lands
