# As what walks without a task, at it. Mobs with the tag mobs.paused stay like that
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=mannequin,tag=mobs.mob,tag=!mobs.paused,distance=..5] if score @s phantom.id = #new mobs.id run function mobs:wake
