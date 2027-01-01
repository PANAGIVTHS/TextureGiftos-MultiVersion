scoreboard players set @s mobs.toad 160
attribute @s scale modifier add mobs:toad -0.68 add_multiplied_total
attribute @s attack_damage modifier add mobs:toad -0.7 add_multiplied_total
attribute @s jump_strength modifier add mobs:toad 0.5 add_multiplied_total
damage @s $HAG_HEX minecraft:magic
playsound minecraft:entity.frog.ambient hostile @a ~ ~ ~ 1.6 0.7
playsound minecraft:entity.illusioner.cast_spell hostile @a ~ ~ ~ 1 1.4
particle minecraft:witch ~ ~0.8 ~ 0.4 0.6 0.4 0 40
particle minecraft:item_slime ~ ~0.5 ~ 0.3 0.3 0.3 0.1 20
title @s actionbar {text:"You are a toad. It passes, or ends when she dies",color:"green"}
