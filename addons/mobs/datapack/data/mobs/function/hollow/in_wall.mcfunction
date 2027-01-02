# It lost health this tick. Stuck inside a wall while it squeezes or climbs, that takes exactly 1 each time: it gets that back,
# because it does not heal. mobs.life: its health times 100
scoreboard players operation #lost mobs.x = @s mobs.life
scoreboard players operation #lost mobs.x -= #life mobs.x
execute unless score #lost mobs.x matches 100 run return 0
execute if block ~ ~1.62 ~ #mobs:open if block ~0.3 ~1.62 ~ #mobs:open if block ~-0.3 ~1.62 ~ #mobs:open if block ~ ~1.62 ~0.3 #mobs:open if block ~ ~1.62 ~-0.3 #mobs:open run return 0
execute store result entity @s Health float 0.01 run scoreboard players get @s mobs.life
scoreboard players operation #life mobs.x = @s mobs.life
# Nobody hit it
data modify entity @s HurtTime set value 0s
scoreboard players set #hurt mobs.hurt 0
