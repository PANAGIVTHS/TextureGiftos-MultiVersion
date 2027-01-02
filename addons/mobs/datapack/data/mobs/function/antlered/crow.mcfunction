# As a part of a crow, at it: it beats its wings
scoreboard players add @s mobs.time 1
execute if score @s mobs.time matches 8 run scoreboard players set @s mobs.time 0
execute if entity @s[tag=mobs.crow_r] if score @s mobs.time matches 0 run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,-0.423f,0.906f],right_rotation:[0f,0f,0f,1f],scale:[0.75f,0.75f,0.75f]}}
execute if entity @s[tag=mobs.crow_r] if score @s mobs.time matches 4 run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0.259f,0.966f],right_rotation:[0f,0f,0f,1f],scale:[0.75f,0.75f,0.75f]}}
execute if entity @s[tag=mobs.crow_l] if score @s mobs.time matches 0 run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0.906f,-0.423f],right_rotation:[0f,0f,0f,1f],scale:[0.75f,0.75f,0.75f]}}
execute if entity @s[tag=mobs.crow_l] if score @s mobs.time matches 4 run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0.966f,0.259f],right_rotation:[0f,0f,0f,1f],scale:[0.75f,0.75f,0.75f]}}
execute if entity @s[tag=mobs.crow_off] run function mobs:antlered/crow_away
