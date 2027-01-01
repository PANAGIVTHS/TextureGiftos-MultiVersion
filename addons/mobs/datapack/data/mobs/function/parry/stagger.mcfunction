# As a mob whose blow was parried. Macro: {time}. For that many ticks it is open: each hit does half as much again
tag @s remove mobs.parried
tag @s add mobs.stunned
$scoreboard players set @s mobs.stun $(time)
execute store result score @s mobs.hp run data get entity @s Health 10
