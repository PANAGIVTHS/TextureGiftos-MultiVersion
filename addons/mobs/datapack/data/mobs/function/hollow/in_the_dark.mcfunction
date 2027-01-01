# Things that happen when a moment of darkness is over
scoreboard players remove @s mobs.dark 1
execute if entity @s[tag=mobs.angry] run return run scoreboard players set @s mobs.dark 0
execute if score @s mobs.dark matches 8 if entity @s[tag=mobs.unseen] run function mobs:hollow/blink_move
execute if score @s mobs.dark matches 0 if entity @s[tag=mobs.at_bed,tag=mobs.woke] run return run function mobs:hollow/bed/gone
execute if score @s mobs.dark matches 0 if entity @s[tag=mobs.at_bed] run function mobs:hollow/bed/wake
