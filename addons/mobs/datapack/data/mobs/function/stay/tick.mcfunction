# Once a second: keeps the mobs whole and busy
# When a step of its task fails, for example because whom it looked at just died, the engine drops the whole task, and the mob would stand there forever
execute as @e[type=zombified_piglin,tag=phantom_driver,scores={phantom.mode=0}] at @s run function mobs:stay/idle
# Where the loaded world ends, the body can be there without what walks, or the other way round. After 3 seconds the engine takes that for dead
execute as @e[type=mannequin,tag=mobs.mob,scores={phantom.lost=20..}] at @s run function mobs:stay/alone
execute as @e[type=zombified_piglin,tag=mobs.driver,scores={phantom.lost=20..}] at @s run function mobs:stay/alone
execute as @e[type=mannequin,tag=mobs.mob] at @s unless entity @a[distance=..96] run function mobs:despawn/check
execute as @e[type=mannequin,tag=mobs.natural] at @s run function mobs:spawn/gone
execute as @e[type=mannequin,tag=mobs.at_site] at @s unless entity @a[distance=..96] run function mobs:site/left
execute as @e[type=marker,tag=mobs.site] at @s run function mobs:site/second
execute as @e[type=zombified_piglin,tag=phantom_driver,tag=!mobs.driver] at @s run function mobs:stay/new_driver
# Those from before the last update
execute as @e[type=zombified_piglin,tag=mobs.driver,tag=!mobs.tough] run function mobs:rig/tough
execute as @e[type=item_display,tag=mobs.part] run function mobs:rig/loose
execute as @a[tag=mobs.lands] at @s run function mobs:locate/land
