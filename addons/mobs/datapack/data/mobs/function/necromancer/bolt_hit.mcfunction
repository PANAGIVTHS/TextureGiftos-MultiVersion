execute as @e[distance=..1.8,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run effect give @s wither 3 0
execute as @e[distance=..1.8,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $NECROMANCER_BOLT minecraft:magic
execute at @s run particle minecraft:soul ~ ~ ~ 0.3 0.3 0.3 0.05 12
execute at @s run playsound minecraft:entity.vex.hurt hostile @a ~ ~ ~ 1 0.5
kill @s
