# The bone is in the ground now. Whoever was near when it lay there is no enemy any more
function mobs:more/take_it {what:"#mobs:bones",much:"one"}
particle minecraft:heart ~ ~1.3 ~ 0.3 0.2 0.3 0 4
playsound minecraft:entity.wolf.ambient hostile @a ~ ~ ~ 0.9 0.9
