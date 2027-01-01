# Who answers? His hounds, or two of the dead on horses
playsound minecraft:entity.wolf_sad.howl hostile @a ~ ~ ~ 3 0.5
execute store result score #pack mobs.x if entity @e[type=skeleton,tag=mobs.horseman,distance=..64]
execute store result score #who mobs.x run random value 1..3
execute if score #pack mobs.x matches 0 if score #who mobs.x matches 1..2 run return run function mobs:rider/horsemen
function mobs:rider/hounds
