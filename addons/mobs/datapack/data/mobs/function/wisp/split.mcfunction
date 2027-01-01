# Three of them are only light
playsound minecraft:entity.illusioner.prepare_mirror hostile @a ~ ~ ~ 1 1.6
particle minecraft:end_rod ~ ~1.2 ~ 0.3 0.3 0.3 0.15 30
kill @e[type=item_display,tag=mobs.false_light,distance=..24]
execute rotated 0 0 positioned ^ ^1.1 ^3 run function mobs:wisp/false_light
execute rotated 120 0 positioned ^ ^1.1 ^3 run function mobs:wisp/false_light
execute rotated 240 0 positioned ^ ^1.1 ^3 run function mobs:wisp/false_light
function mobs:more/hop_away {far:5}
