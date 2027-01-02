# As something that flies straight ahead, at it
scoreboard players remove @s mobs.time 1
execute if score @s mobs.time matches ..0 run return run kill @s
execute rotated as @s run tp @s ^ ^ ^0.75
execute if entity @s[tag=mobs.shot_axe] run function mobs:shots/spin
execute if entity @s[tag=mobs.shot_axe_big] run function mobs:shots/spin
execute if entity @s[tag=mobs.shot_web] at @s run particle minecraft:item_cobweb ~ ~ ~ 0.1 0.1 0.1 0.02 4
execute if entity @s[tag=mobs.shot_web] at @s run particle minecraft:end_rod ~ ~ ~ 0 0 0 0 1
execute if entity @s[tag=mobs.shot_venom] at @s run particle minecraft:dust{color:[0.45,0.9,0.15],scale:1.5} ~ ~ ~ 0.12 0.12 0.12 0 5
execute if entity @s[tag=mobs.shot_venom] at @s run particle minecraft:item_slime ~ ~ ~ 0.1 0.1 0.1 0 1
execute if entity @s[tag=mobs.shot_soul] at @s run particle minecraft:soul_fire_flame ~ ~ ~ 0.15 0.15 0.15 0.01 6
execute if entity @s[tag=mobs.shot_soul] at @s run particle minecraft:soul ~ ~ ~ 0.1 0.1 0.1 0.02 1
execute if entity @s[tag=mobs.shot_slag] at @s run particle minecraft:flame ~ ~ ~ 0.15 0.15 0.15 0.02 6
execute if entity @s[tag=mobs.shot_slag] at @s run particle minecraft:falling_lava ~ ~ ~ 0.15 0.15 0.15 0 2
execute if entity @s[tag=mobs.shot_ember] at @s run particle minecraft:flame ~ ~ ~ 0.3 0.3 0.3 0.01 4
execute if entity @s[tag=mobs.shot_ember] at @s run particle minecraft:smoke ~ ~ ~ 0.2 0.2 0.2 0.01 2
execute if entity @s[tag=mobs.shot_spear] at @s run particle minecraft:soul_fire_flame ^ ^ ^-0.4 0 0 0 0 2
execute if entity @s[tag=mobs.shot_spear] at @s run particle minecraft:crit ^ ^ ^0.4 0.05 0.05 0.05 0 3
execute if entity @s[tag=mobs.shot_spear] at @s run particle minecraft:end_rod ~ ~ ~ 0 0 0 0 1
execute if entity @s[tag=mobs.shot_shard] at @s run particle minecraft:block{block_state:"minecraft:cobbled_deepslate"} ~ ~ ~ 0.08 0.08 0.08 0 4
execute if entity @s[tag=mobs.shot_shard] at @s run particle minecraft:crit ~ ~ ~ 0.05 0.05 0.05 0 2
execute if entity @s[tag=mobs.shot_pumpkin] at @s run particle minecraft:flame ~ ~ ~ 0.15 0.15 0.15 0.01 4
execute if entity @s[type=item_display] at @s run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 1
# The light of the lantern is slow and comes after you
execute if entity @s[tag=mobs.shot_light] at @s run particle minecraft:end_rod ~ ~ ~ 0.05 0.05 0.05 0.01 2
function mobs:wild/looks
execute at @s positioned ~ ~-0.9 ~ if entity @e[distance=..1.2,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run return run function mobs:shots/hit
execute at @s unless block ~ ~ ~ #mobs:open run function mobs:shots/hit
