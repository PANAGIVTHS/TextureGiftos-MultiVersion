# Every tick: what the newer mobs throw, and the time of day
execute as @e[type=marker,tag=mobs.shot] at @s run function mobs:shots/tick
execute as @e[scores={mobs.webbed=1..}] at @s run function mobs:shots/web_tick
execute as @e[scores={mobs.noosed=1..}] at @s run function mobs:headsman/noosed
execute as @e[type=marker,tag=mobs.egg_sac] at @s run function mobs:brood/egg_tick
execute as @e[type=skeleton_horse,tag=mobs.ghost] at @s run function mobs:rider/ghost
execute as @e[type=marker,tag=mobs.embers] at @s run function mobs:rider/embers
execute if score #beat20 mobs.time matches 0 run function mobs:more/second
