# A ball of smoke at his feet, and he is off
playsound minecraft:entity.firework_rocket.blast hostile @a ~ ~ ~ 1 0.6
playsound minecraft:block.fire.extinguish hostile @a ~ ~ ~ 1 0.8
particle minecraft:campfire_cosy_smoke ~ ~0.8 ~ 0.9 0.5 0.9 0.01 45
particle minecraft:large_smoke ~ ~0.8 ~ 0.9 0.6 0.9 0.03 60
effect give @a[gamemode=!creative,gamemode=!spectator,distance=..4] blindness 3 0 true
effect give @s speed 4 1 true
