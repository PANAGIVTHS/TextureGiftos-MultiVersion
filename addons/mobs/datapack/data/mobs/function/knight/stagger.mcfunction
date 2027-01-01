# Parried: two seconds without a guard
function mobs:parry/stagger {time:40}
function mobs:knight/drop_guard
playsound minecraft:entity.wither_skeleton.hurt hostile @a ~ ~ ~ 1 0.6
execute rotated as @s rotated ~ 0 run function mobs:knight/knock
