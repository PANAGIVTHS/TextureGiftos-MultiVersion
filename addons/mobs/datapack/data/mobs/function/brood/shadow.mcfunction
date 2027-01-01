# While she is in the air: follows you, and stops shortly before she comes down
scoreboard players remove @s mobs.state 1
execute if score @s mobs.state matches ..0 run return run tag @s remove mobs.aloft
scoreboard players operation #new mobs.id = @s phantom.id
execute if score @s mobs.state matches 12..30 at @p[gamemode=!creative,gamemode=!spectator,distance=..40] unless block ~ ~-0.5 ~ #mobs:open run function mobs:more/go_there
execute at @s run particle minecraft:dust{color:[0.05,0.0,0.05],scale:2.2} ~ ~0.05 ~ 1 0 1 0 14
execute at @s if score #beat8 mobs.time matches 0 run playsound minecraft:entity.warden.heartbeat hostile @a ~ ~ ~ 2 1.2
