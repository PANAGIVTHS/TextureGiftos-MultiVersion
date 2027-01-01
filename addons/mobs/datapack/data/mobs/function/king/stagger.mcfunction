# Parried: for a moment he is open
function mobs:parry/stagger {time:32}
function mobs:king/anim/stagger/play
playsound minecraft:entity.iron_golem.damage hostile @a ~ ~ ~ 1.4 0.6
playsound minecraft:entity.wither_skeleton.hurt hostile @a ~ ~ ~ 1.4 0.5
