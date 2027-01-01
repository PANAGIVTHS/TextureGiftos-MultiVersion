execute as @e[type=marker,tag=mobs.egg] at @s run function mobs:egg
execute store result score #now mobs.time run time query gametime
scoreboard players operation #beat4 mobs.time = #now mobs.time
scoreboard players operation #beat4 mobs.time %= #4 mobs.time
scoreboard players operation #beat20 mobs.time = #now mobs.time
scoreboard players operation #beat20 mobs.time %= #20 mobs.time
execute as @e[type=mannequin,tag=mobs.mob] at @s run function mobs:each
# A model without a living mob below it: that one just died
execute as @e[type=item_display,tag=mobs.lead] unless score @s mobs.seen = #now mobs.time at @s run function mobs:dead
execute as @e[type=item_display,tag=mobs.rock] at @s run function mobs:troll/rock
# A reload puts every body back into the team of the engine
execute if score #beat20 mobs.time matches 0 run team join mobs.nameless @e[type=mannequin,tag=mobs.hidden]
execute as @e[type=marker,tag=mobs.wave] at @s run function mobs:king/wave
execute as @e[type=marker,tag=mobs.bolt] at @s run function mobs:necromancer/bolt
# Skeletons fall apart without their necromancer
execute as @e[type=skeleton,tag=mobs.minion] run scoreboard players remove @s mobs.time 1
execute as @e[type=skeleton,tag=mobs.minion,scores={mobs.time=..0}] run kill @s
