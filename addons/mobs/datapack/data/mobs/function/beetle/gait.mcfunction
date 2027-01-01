# When it pushes its ball, it walks backwards behind it
execute if entity @s[tag=mobs.hauling] if score @s mobs.gait matches 1..2 run scoreboard players set @s mobs.gait 3
