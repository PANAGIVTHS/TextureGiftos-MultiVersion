playsound minecraft:entity.player.attack.knockback hostile @a ~ ~ ~ 1 0.8
function mobs:rig/hit_nearest {range:2.4,damage:$ARCHER_KICK}
effect give @e[tag=mobs.struck,distance=..6] slowness 1 3 true
