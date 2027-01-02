# Nobody comes out of its arms alive
playsound minecraft:entity.warden.attack_impact hostile @a ~ ~ ~ 1 1.3
playsound minecraft:block.bone_block.break hostile @a ~ ~ ~ 2 0.5
tag @s add mobs.attacker
execute at @a[tag=mobs.caught,distance=..6] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1.4 ~ 0.2 0.3 0.2 0.1 40
execute as @a[tag=mobs.caught,distance=..6] run damage @s $HOLLOW_GRAB minecraft:mob_attack by @e[type=mannequin,tag=mobs.attacker,limit=1]
tag @s remove mobs.attacker
