# As whoever was hit
execute store result storage mobs: dusk.damage int 1 run scoreboard players get @n[type=item_display,tag=mobs.dusk_arrow] mobs.x
kill @n[type=item_display,tag=mobs.dusk_arrow]
function mobs:dusk/arrow_damage with storage mobs: dusk
