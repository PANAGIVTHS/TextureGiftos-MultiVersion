# Like dusk/goal, but where they will be if they keep running like that. Four fifths of the way, so turning around is enough to dodge it
function mobs:dusk/goal
execute store result score #far mobs.x run data get entity @s Pos[0] 100
execute store result score #way mobs.x run data get entity @e[type=marker,tag=mobs.goal,limit=1] Pos[0] 100
execute store result score #z mobs.x run data get entity @s Pos[2] 100
execute store result score #z0 mobs.x run data get entity @e[type=marker,tag=mobs.goal,limit=1] Pos[2] 100
# How far away, roughly: the longer side and half of the shorter one
scoreboard players operation #far mobs.x -= #way mobs.x
scoreboard players operation #z mobs.x -= #z0 mobs.x
execute if score #far mobs.x matches ..-1 run scoreboard players operation #far mobs.x *= #-1 mobs.x
execute if score #z mobs.x matches ..-1 run scoreboard players operation #z mobs.x *= #-1 mobs.x
scoreboard players operation #long mobs.x = #far mobs.x
scoreboard players operation #long mobs.x > #z mobs.x
scoreboard players operation #far mobs.x < #z mobs.x
scoreboard players operation #far mobs.x /= #2 mobs.x
scoreboard players operation #long mobs.x += #far mobs.x
# 2 blocks a tick, and 4 ticks in each step that was measured
scoreboard players operation #x mobs.x = #step_x mobs.x
scoreboard players operation #z mobs.x = #step_z mobs.x
scoreboard players operation #x mobs.x *= #long mobs.x
scoreboard players operation #z mobs.x *= #long mobs.x
execute store result storage mobs: goal.x double 0.000001 run scoreboard players get #x mobs.x
execute store result storage mobs: goal.z double 0.000001 run scoreboard players get #z mobs.x
execute as @e[type=marker,tag=mobs.goal] at @s run function mobs:dusk/goal_moves with storage mobs: goal
