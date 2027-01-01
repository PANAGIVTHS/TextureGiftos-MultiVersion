# She has you. Hit her hard, and she lets go
function mobs:rig/strike {ahead:1.4,range:1.9,damage:$COUNTESS_CLAW}
execute if entity @e[tag=mobs.struck,distance=..12] run tag @s add mobs.drinking
scoreboard players set @e[tag=mobs.struck,distance=..12] mobs.snared 34
execute as @e[tag=mobs.struck,distance=..12] run function mobs:wild/hold_fast
tag @e[tag=mobs.struck,distance=..12] add mobs.bitten
playsound minecraft:entity.cat.hiss hostile @a ~ ~ ~ 1 0.5
