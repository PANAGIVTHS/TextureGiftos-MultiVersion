tag @s add mobs.dying
scoreboard players set @s mobs.time 0
scoreboard players operation #id mobs.id = @s mobs.id
execute as @e[type=item_display,tag=mobs.part,distance=..3] if score @s mobs.id = #id mobs.id run function mobs:troll/let_go
summon experience_orb ~ ~-2 ~ {Value:25}
