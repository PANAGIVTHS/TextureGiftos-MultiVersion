# As whoever was hit
execute store result storage mobs: missile.damage int 1 run scoreboard players get @n[type=item_display,tag=mobs.missile] mobs.x
function mobs:rig/missile_damage with storage mobs: missile
execute at @s run playsound minecraft:item.trident.hit hostile @a ~ ~ ~ 1 1.4
kill @n[type=item_display,tag=mobs.missile]
