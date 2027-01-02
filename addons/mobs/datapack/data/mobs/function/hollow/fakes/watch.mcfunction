# As a player: from now on, where do they turn?
$scoreboard players set @s mobs.fakes $(ticks)
execute store result score @s mobs.yaw run data get entity @s Rotation[0]
scoreboard players set @s mobs.turned 0
scoreboard players set @s mobs.fooled 0
