function mobs:rig/quake {range:5,damage:$GARGOYLE_POUND}
playsound minecraft:item.mace.smash_ground_heavy hostile @a ~ ~ ~ 1.6 0.6
particle minecraft:block{block_state:"minecraft:deepslate"} ~ ~0.1 ~ 2.2 0.1 2.2 0.1 130
execute as @e[distance=..5,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] at @s unless block ~ ~-0.3 ~ #mobs:open run effect give @s slowness 2 2 true
