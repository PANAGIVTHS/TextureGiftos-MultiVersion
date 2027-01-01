# An axe on the raised shield: it hangs off the arm for 5 seconds
scoreboard players set @s mobs.wait 100
tag @s add mobs.no_shield
function mobs:knight/drop_guard
tag @s remove mobs.guarding
data modify entity @s equipment.offhand.components."minecraft:item_model" set value "mobs:knight_shield_off"
playsound minecraft:item.shield.break hostile @a ~ ~ ~ 1.2 0.8
execute rotated as @s rotated ~ 0 positioned ^0.3 ^1.2 ^0.6 run particle minecraft:item{item:"minecraft:iron_ingot"} ~ ~ ~ 0.2 0.2 0.2 0.12 20
