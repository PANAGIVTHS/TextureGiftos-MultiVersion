# For everyone of them that died, the others get stronger
execute store result score #near mobs.x if entity @e[type=mannequin,tag=mobs.cultist,distance=..24]
execute if score #near mobs.x > @s mobs.state run scoreboard players operation @s mobs.state = #near mobs.x
scoreboard players operation #lost mobs.x = @s mobs.state
scoreboard players operation #lost mobs.x -= #near mobs.x
execute if score #lost mobs.x > @s mobs.rest run function mobs:cultist/feed
execute if score #lost mobs.x > @s mobs.rest run scoreboard players operation @s mobs.rest = #lost mobs.x
execute if score @s mobs.rest matches 1 run effect give @s strength 3 0
execute if score @s mobs.rest matches 2.. run effect give @s strength 3 1
execute if score @s mobs.rest matches 1.. run effect give @s speed 3 0
execute if score @s mobs.rest matches 1.. run particle minecraft:dust{color:[0.7,0.0,0.05],scale:1.2} ~ ~1 ~ 0.35 0.6 0.35 0 8
