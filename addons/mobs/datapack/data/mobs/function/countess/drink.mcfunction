execute unless entity @s[tag=mobs.drinking] run return 0
playsound minecraft:entity.generic.drink hostile @a ~ ~ ~ 1.2 0.7
execute as @e[tag=mobs.bitten,distance=..5] run damage @s $COUNTESS_DRAIN minecraft:magic by @n[type=mannequin,tag=mobs.countess,distance=..64]
execute at @e[tag=mobs.bitten,distance=..5] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1.4 ~ 0.2 0.2 0.2 0.1 14
execute if entity @e[tag=mobs.bitten,distance=..5] run effect give @s instant_health 1 2 true
