# Only if it got hold of someone
execute unless entity @s[tag=mobs.holds] run return 0
function mobs:rig/strike {ahead:1.2,range:1.6,damage:$HOUND_TEAR}
playsound minecraft:entity.wolf_angry.growl hostile @a ~ ~ ~ 0.9 1.3
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12
effect give @e[tag=mobs.struck,distance=..12] slowness 1 3 true
scoreboard players add @s mobs.state 1
execute if score @s mobs.state matches 3.. run tag @s remove mobs.holds
