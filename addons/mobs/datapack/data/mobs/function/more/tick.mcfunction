# Every tick: what the newer mobs throw, and the time of day
scoreboard players operation #beat8 mobs.time = #now mobs.time
scoreboard players operation #beat8 mobs.time %= #8 mobs.time
execute as @e[type=#mobs:shots,tag=mobs.shot] at @s run function mobs:shots/tick
execute as @e[scores={mobs.webbed=1..}] at @s run function mobs:shots/web_tick
execute as @e[scores={mobs.noosed=1..}] at @s run function mobs:headsman/noosed
execute as @e[type=marker,tag=mobs.egg_sac] at @s run function mobs:brood/egg_tick
execute as @e[type=marker,tag=mobs.zone] at @s run function mobs:zones/tick
execute as @e[type=item_display,tag=mobs.false_light] at @s run function mobs:wisp/light_tick
execute as @e[type=mannequin,tag=mobs.aloft] run function mobs:brood/shadow
execute as @e[type=skeleton_horse,tag=mobs.ghost] at @s run function mobs:rider/ghost
execute as @e[type=marker,tag=mobs.embers] at @s run function mobs:rider/embers
execute if score #beat20 mobs.time matches 0 run function mobs:more/second
