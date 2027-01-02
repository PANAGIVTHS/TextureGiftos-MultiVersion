summon marker ~ ~ ~ {Tags:["mobs.foot","mobs.new_foot"]}
scoreboard players operation @n[type=marker,tag=mobs.new_foot] mobs.left = #fall mobs.x
$execute as @n[type=marker,tag=mobs.new_foot] at @s facing ~$(x) ~ ~$(z) run rotate @s ~ 0
tag @e[type=marker,tag=mobs.new_foot] remove mobs.new_foot
