# Macro: {body,walks}
tag @s remove mobs.gone
data modify entity @s Invulnerable set value 0b
$attribute @s scale base set $(body)
$function mobs:more/walks_as {walks:$(walks)}
scoreboard players operation #id mobs.id = @s mobs.id
execute as @e[type=magma_cube,tag=mobs.box,distance=..40] if score @s mobs.id = #id mobs.id run scoreboard players set @s mobs.time 4
