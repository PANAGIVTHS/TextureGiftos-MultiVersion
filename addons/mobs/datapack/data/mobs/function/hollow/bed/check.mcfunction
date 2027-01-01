# Is somebody asleep near it? Not every night
execute if score @s mobs.slept matches 1.. run return 0
execute as @a[gamemode=!creative,gamemode=!spectator,distance=..64] if data entity @s sleeping_pos run tag @s add mobs.asleep
execute if entity @a[tag=mobs.asleep,distance=..64] run function mobs:hollow/bed/visit
tag @a[tag=mobs.asleep] remove mobs.asleep
