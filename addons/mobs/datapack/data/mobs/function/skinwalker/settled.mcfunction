# The skin fits
tag @s remove mobs.shaking
data modify entity @s pose set value "standing"
tag @s add mobs.disguised
scoreboard players set @s mobs.gait 3
scoreboard players set @s mobs.wait 0
scoreboard players set @s mobs.glance 0
effect give @s regeneration 12 2 true
playsound minecraft:block.bone_block.break hostile @a ~ ~ ~ 1 0.7
scoreboard players set @s mobs.rest 0
