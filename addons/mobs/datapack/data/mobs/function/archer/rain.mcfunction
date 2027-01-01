# As the place where the arrows come down, at it
scoreboard players remove @s mobs.time 1
execute if score @s mobs.time matches ..0 run return run kill @s
execute if score #beat4 mobs.time matches 0 run particle minecraft:dust{color:[1.0,0.45,0.1],scale:1.3} ~ ~0.1 ~ 1.4 0 1.4 0 14
execute if score @s mobs.time matches 46 run playsound minecraft:block.note_block.didgeridoo hostile @a ~ ~ ~ 1 0.5
execute if score @s mobs.time matches ..24 run function mobs:archer/rain_drop
