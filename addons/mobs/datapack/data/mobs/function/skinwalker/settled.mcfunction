# The skin fits
tag @s remove mobs.shaking
data modify entity @s pose set value "standing"
tag @s add mobs.disguised
scoreboard players set @s mobs.gait 3
scoreboard players set @s mobs.wait 0
scoreboard players set @s mobs.glance 0
scoreboard players set @s mobs.caught 0
scoreboard players set @s mobs.exposed 0
function mobs:more/heal {by:75,to:75}
playsound minecraft:block.bone_block.break hostile @a ~ ~ ~ 1 0.7
scoreboard players set @s mobs.rest 0
