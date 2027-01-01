# A chest stands in the middle of a block, and straight
function mobs:rig/hide
tag @s add mobs.silent
execute align xz run tp @s ~0.5 ~ ~0.5
execute align xz positioned ~0.5 ~ ~0.5 run summon interaction ~ ~ ~ {width:0.95f,height:0.9f,response:1b,Tags:["mobs.lid","mobs.new_part"]}
scoreboard players operation @e[type=interaction,tag=mobs.new_part] mobs.id = @s mobs.id
tag @e[type=interaction,tag=mobs.new_part] remove mobs.new_part
function mobs:mimic/straight
function mobs:mimic/anim/shut/play
tag @s add mobs.locked
