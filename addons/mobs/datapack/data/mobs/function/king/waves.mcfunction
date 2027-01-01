# Fire that runs through the ground, straight on and to both sides
summon marker ^ ^ ^2.5 {Tags:["mobs.wave","mobs.new_part"]}
execute rotated ~ 0 as @e[type=marker,tag=mobs.new_part,distance=..6] run function mobs:king/wave_start
execute rotated ~28 0 run summon marker ^ ^ ^2.5 {Tags:["mobs.wave","mobs.new_part"]}
execute rotated ~28 0 as @e[type=marker,tag=mobs.new_part,distance=..6] run function mobs:king/wave_start
execute rotated ~-28 0 run summon marker ^ ^ ^2.5 {Tags:["mobs.wave","mobs.new_part"]}
execute rotated ~-28 0 as @e[type=marker,tag=mobs.new_part,distance=..6] run function mobs:king/wave_start
