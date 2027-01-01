# Breaks a flask at its own feet, and runs
scoreboard players set @s mobs.state 140
swing @s offhand
playsound minecraft:entity.splash_potion.break hostile @a ~ ~ ~ 1 0.7
playsound minecraft:block.fire.extinguish hostile @a ~ ~ ~ 0.8 0.6
particle minecraft:campfire_cosy_smoke ~ ~0.6 ~ 1 0.6 1 0.01 24
summon area_effect_cloud ~ ~ ~ {Radius:2.6f,Duration:80,RadiusPerTick:-0.012f,ReapplicationDelay:15,potion_contents:{custom_color:7065154,custom_effects:[{id:"minecraft:poison",amplifier:0,duration:60},{id:"minecraft:blindness",amplifier:0,duration:50}]}}
