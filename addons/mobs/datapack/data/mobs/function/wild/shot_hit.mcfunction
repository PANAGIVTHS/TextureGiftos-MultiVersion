# As one of these shots, at it, where it came down
execute if entity @s[tag=mobs.shot_fire] as @e[distance=..1.7,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $IMP_FIRE minecraft:mob_projectile by @n[type=mannequin,tag=mobs.imp,distance=..64]
execute if entity @s[tag=mobs.shot_fire] as @e[distance=..1.7,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run data merge entity @s {Fire:60s}
execute if entity @s[tag=mobs.shot_feather] as @e[distance=..1.4,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $HARPY_FEATHER minecraft:mob_projectile by @n[type=mannequin,tag=mobs.harpy,distance=..64]
execute if entity @s[tag=mobs.shot_blood] as @e[distance=..1.9,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $COUNTESS_BLOOD minecraft:mob_projectile by @n[type=mannequin,tag=mobs.countess,distance=..64]
execute if entity @s[tag=mobs.shot_acid] as @e[distance=..1.8,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $BEETLE_ACID minecraft:mob_projectile by @n[type=mannequin,tag=mobs.beetle,distance=..64]
execute if entity @s[tag=mobs.shot_acid] run effect give @e[distance=..1.8,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] poison 4 0
execute if entity @s[tag=mobs.shot_fire] run playsound minecraft:block.lava.extinguish hostile @a ~ ~ ~ 0.8 1.2
execute if entity @s[tag=mobs.shot_fire] run particle minecraft:flame ~ ~ ~ 0.2 0.2 0.2 0.08 22
execute if entity @s[tag=mobs.shot_feather] run playsound minecraft:entity.arrow.hit hostile @a ~ ~ ~ 0.8 1.4
execute if entity @s[tag=mobs.shot_blood] run playsound minecraft:block.honey_block.break hostile @a ~ ~ ~ 1 0.7
execute if entity @s[tag=mobs.shot_blood] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~ ~ 0.3 0.3 0.3 0.1 25
execute if entity @s[tag=mobs.shot_acid] run playsound minecraft:block.lava.extinguish hostile @a ~ ~ ~ 0.6 1.6
execute if entity @s[tag=mobs.shot_acid] run particle minecraft:item_slime ~ ~ ~ 0.3 0.3 0.3 0.1 12
