# Through everyone in its way, up to the first wall
playsound minecraft:entity.warden.sonic_boom hostile @a ~ ~ ~ 1.2 1.6
playsound minecraft:item.trident.thunder hostile @a ~ ~ ~ 0.7 1.8
tag @e[tag=mobs.struck] remove mobs.struck
scoreboard players set #far mobs.x 56
execute as @n[type=marker,tag=mobs.sight,distance=..16] at @s run function mobs:dusk/pierce_on
execute as @e[tag=mobs.struck] run function mobs:dusk/pierced
function mobs:dusk/charge_ends
