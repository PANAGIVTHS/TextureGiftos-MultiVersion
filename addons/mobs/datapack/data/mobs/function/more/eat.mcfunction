# As a mob, at it: eats one thing that lies there, and gets better
execute as @n[type=item,distance=..3.5,tag=!mobs.mine] if items entity @s contents #mobs:carrion run function mobs:more/eaten
effect give @s instant_health 1 0 true
effect give @s regeneration 4 1 true
