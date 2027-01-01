playsound minecraft:entity.bee.sting hostile @a ~ ~ ~ 1.2 0.7
function mobs:rig/hit_nearest {range:2.2,damage:$DOCTOR_NEEDLE}
effect give @e[tag=mobs.struck,distance=..6] slowness 3 2
effect give @e[tag=mobs.struck,distance=..6] nausea 5 0
