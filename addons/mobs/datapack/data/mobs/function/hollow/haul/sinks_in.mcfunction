execute if score @s mobs.beat matches ..5 as @n[type=marker,tag=mobs.hole] at @s run tp @s ~ ~-0.2 ~
execute unless score @s mobs.beat matches 5.. run return 0
execute as @n[type=marker,tag=mobs.hole] at @s positioned ~ ~0.3 ~ align y run tp @s ~ ~ ~
scoreboard players set @s mobs.beat 0
scoreboard players set @s mobs.haul 6
