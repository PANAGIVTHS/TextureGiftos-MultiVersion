execute as @e[type=minecraft:text_display,tag=damage_numbers.number] run function damage_numbers:animate
execute if score #off damage_numbers matches 1 run return 0
scoreboard players add #now damage_numbers 1

# Show what the players did since the last tick
execute at @a[tag=damage_numbers.hit] as @e[type=!#damage_numbers:not_alive,distance=..128,scores={damage_numbers.health=0..}] run function damage_numbers:check
execute if entity @a[tag=damage_numbers.kill,limit=1] run function damage_numbers:find_dead
tag @a remove damage_numbers.hit
tag @a remove damage_numbers.kill
tag @a remove damage_numbers.falling

# Remember everyone's health. Mobs close to a player every tick, others every 10 ticks.
execute at @a as @e[type=!#damage_numbers:not_alive,distance=..64,tag=!damage_numbers.ignored] unless score @s damage_numbers.health matches 0.. run function damage_numbers:meet
scoreboard players operation #group damage_numbers = #now damage_numbers
scoreboard players operation #group damage_numbers %= #10 damage_numbers
execute at @a as @e[type=!#damage_numbers:not_alive,distance=..64,scores={damage_numbers.health=0..}] if score @s damage_numbers.group = #group damage_numbers run function damage_numbers:remember
execute at @a as @e[type=!#damage_numbers:not_alive,distance=..7,scores={damage_numbers.health=0..},limit=12,sort=nearest] run function damage_numbers:remember

# Forget mobs that are gone, once every 30 seconds
scoreboard players add #clean damage_numbers 1
execute if score #clean damage_numbers matches 600.. run function damage_numbers:find_dead
