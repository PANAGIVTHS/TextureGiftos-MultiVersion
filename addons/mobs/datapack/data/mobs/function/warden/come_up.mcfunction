tag @s remove mobs.sunken
function mobs:warden/size {body:$WARDEN_HITBOX,walks:1.28}
scoreboard players operation #id mobs.id = @s mobs.id
execute as @e[type=magma_cube,tag=mobs.box,distance=..24] if score @s mobs.id = #id mobs.id run scoreboard players set @s mobs.time 4
function mobs:rig/show
function mobs:rig/labels
execute unless entity @s[tag=mobs.broken] run attribute @s armor base set $WARDEN_ARMOR
execute if entity @s[tag=mobs.broken] run attribute @s armor base set 3
function mobs:warden/anim/rise/play
tag @s add mobs.locked
