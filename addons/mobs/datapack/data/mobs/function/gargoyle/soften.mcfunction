attribute @s armor base set $GARGOYLE_ARMOR
attribute @s armor_toughness base set 0
playsound minecraft:block.deepslate.break hostile @a ~ ~ ~ 1.3 0.8
# Splinters fly off
tag @s add mobs.attacker
execute as @e[distance=..3.2,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $GARGOYLE_GUST minecraft:mob_attack by @n[type=mannequin,tag=mobs.attacker]
tag @s remove mobs.attacker
particle minecraft:block{block_state:"minecraft:cobbled_deepslate"} ~ ~1 ~ 1 0.8 1 0.1 90
