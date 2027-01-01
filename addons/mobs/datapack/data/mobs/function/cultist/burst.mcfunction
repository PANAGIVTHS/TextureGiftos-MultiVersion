playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 0.8 1.5
playsound minecraft:entity.slime.squish hostile @a ~ ~ ~ 2 0.5
particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.6 0.6 0.6 0.5 150
particle minecraft:dust{color:[0.7,0.0,0.05],scale:2.5} ~ ~1 ~ 1.4 0.8 1.4 0 80
tag @s add mobs.attacker
execute as @e[distance=..3.4,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $CULTIST_BURST minecraft:mob_attack by @e[type=mannequin,tag=mobs.attacker,limit=1]
tag @s remove mobs.attacker
kill @s
