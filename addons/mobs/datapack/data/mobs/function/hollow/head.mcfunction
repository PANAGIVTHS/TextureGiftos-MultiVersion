# A third cube that takes hits, where its head is right now. The head leans a lot, so it follows the head of the model
scoreboard players set #boxes mobs.x 0
execute as @e[type=magma_cube,tag=mobs.box_head,distance=..16] if score @s mobs.id = #id mobs.id run function mobs:rig/box_tick {y:2.9}
execute if score #beat20 mobs.time matches 0 if score #boxes mobs.x matches 0 run function mobs:rig/box {width:2.35,part:"head"}
execute on passengers if entity @s[tag=mobs.is_head] at @s run function mobs:hollow/head_at
