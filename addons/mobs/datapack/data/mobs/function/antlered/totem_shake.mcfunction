# As the totem that was hit
execute store result score #way mobs.x run random value 0..1
execute if score #way mobs.x matches 0 run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,1.7f,0f],left_rotation:[0f,0f,0.07f,0.998f],right_rotation:[0f,0f,0f,1f],scale:[1.1f,1.2f,1.1f]}}
execute if score #way mobs.x matches 1 run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,1.7f,0f],left_rotation:[0.06f,0f,-0.05f,0.997f],right_rotation:[0f,0f,0f,1f],scale:[1.1f,1.2f,1.1f]}}
schedule function mobs:antlered/totem_grow 3t append
