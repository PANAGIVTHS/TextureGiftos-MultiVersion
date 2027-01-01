# As a mob that is under the ground or up in the air: nothing to bump into, and nothing to hit
attribute @s scale base set 0.1
function mobs:more/walks_as {walks:0.1}
scoreboard players operation #id mobs.id = @s mobs.id
execute as @e[type=magma_cube,tag=mobs.box,distance=..24] if score @s mobs.id = #id mobs.id run scoreboard players set @s mobs.time -1000000000
