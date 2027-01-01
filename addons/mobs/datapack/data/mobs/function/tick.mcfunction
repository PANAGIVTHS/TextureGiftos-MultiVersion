execute as @e[type=marker,tag=mobs.egg] at @s run function mobs:egg
execute store result score #now mobs.time run time query gametime
execute as @e[type=mannequin,tag=mobs.troll] at @s run function mobs:troll/tick
execute as @e[type=mannequin,tag=mobs.knight] at @s run function mobs:knight/tick
# A model without a living mob below it: that one just died
execute as @e[type=item_display,tag=mobs.lead] unless score @s mobs.seen = #now mobs.time at @s run function mobs:troll/dead
execute as @e[type=item_display,tag=mobs.rock] at @s run function mobs:troll/rock
