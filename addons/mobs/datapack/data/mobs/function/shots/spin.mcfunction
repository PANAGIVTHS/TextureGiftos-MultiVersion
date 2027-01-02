# As an axe in the air: it turns over forwards, once every 8 ticks, and its edge goes first
scoreboard players operation #turn mobs.x = @s mobs.time
scoreboard players operation #turn mobs.x %= #8 mobs.time
execute if score #turn mobs.x matches 0 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0.7071f,0f,0.7071f],scale:[1f,1f,1f]}}
execute if score #turn mobs.x matches 1 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,0f,0f],left_rotation:[0.3827f,0f,0f,-0.9239f],right_rotation:[0f,0.7071f,0f,0.7071f],scale:[1f,1f,1f]}}
execute if score #turn mobs.x matches 2 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,0f,0f],left_rotation:[0.7071f,0f,0f,-0.7071f],right_rotation:[0f,0.7071f,0f,0.7071f],scale:[1f,1f,1f]}}
execute if score #turn mobs.x matches 3 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,0f,0f],left_rotation:[0.9239f,0f,0f,-0.3827f],right_rotation:[0f,0.7071f,0f,0.7071f],scale:[1f,1f,1f]}}
execute if score #turn mobs.x matches 4 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,0f,0f],left_rotation:[1f,0f,0f,0f],right_rotation:[0f,0.7071f,0f,0.7071f],scale:[1f,1f,1f]}}
execute if score #turn mobs.x matches 5 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,0f,0f],left_rotation:[0.9239f,0f,0f,0.3827f],right_rotation:[0f,0.7071f,0f,0.7071f],scale:[1f,1f,1f]}}
execute if score #turn mobs.x matches 6 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,0f,0f],left_rotation:[0.7071f,0f,0f,0.7071f],right_rotation:[0f,0.7071f,0f,0.7071f],scale:[1f,1f,1f]}}
execute if score #turn mobs.x matches 7 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,0f,0f],left_rotation:[0.3827f,0f,0f,0.9239f],right_rotation:[0f,0.7071f,0f,0.7071f],scale:[1f,1f,1f]}}
