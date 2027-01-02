# As a mob: it gets better. Macro: {by,to}, both in percent of its full health: so much comes back, but never to more than that.
# The Hollow does not heal, whoever does it
execute if entity @s[tag=mobs.hollow] run return 0
execute store result score #life mobs.x run data get entity @s Health 100
execute if score #life mobs.x matches ..0 run return 0
$execute store result score #most mobs.x run attribute @s max_health get $(to)
execute if score #life mobs.x >= #most mobs.x run return 0
$execute store result score #more mobs.x run attribute @s max_health get $(by)
scoreboard players operation #life mobs.x += #more mobs.x
scoreboard players operation #life mobs.x < #most mobs.x
execute store result entity @s Health float 0.01 run scoreboard players get #life mobs.x
