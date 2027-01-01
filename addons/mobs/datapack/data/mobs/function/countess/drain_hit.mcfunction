# She has you. Hit her hard, and she lets go
function mobs:rig/strike {ahead:2.4,range:3,damage:$COUNTESS_CLAW}
# She pulls you close
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 if block ~ ~ ~ #mobs:open if block ~ ~1 ~ #mobs:open run tp @e[tag=mobs.struck,distance=..12] ~ ~ ~
execute if entity @e[tag=mobs.struck,distance=..12] run tag @s add mobs.drinking
scoreboard players set @e[tag=mobs.struck,distance=..12] mobs.snared 34
execute as @e[tag=mobs.struck,distance=..12] run function mobs:wild/hold_fast
tag @e[tag=mobs.struck,distance=..12] add mobs.bitten
playsound minecraft:entity.cat.hiss hostile @a ~ ~ ~ 1 0.5
