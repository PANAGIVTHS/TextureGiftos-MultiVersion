# As the toad, at it
scoreboard players remove @s mobs.toad 1
execute if score #beat20 mobs.time matches 0 if predicate {condition:"random_chance",type:"random_chance",chance:0.4} run playsound minecraft:entity.frog.ambient hostile @a ~ ~ ~ 1 1
execute if score #beat20 mobs.time matches 0 unless entity @e[type=mannequin,tag=mobs.hag,distance=..64] run scoreboard players set @s mobs.toad 0
execute if score @s mobs.toad matches 1.. run return 0
attribute @s scale modifier remove mobs:toad
attribute @s attack_damage modifier remove mobs:toad
attribute @s jump_strength modifier remove mobs:toad
particle minecraft:poof ~ ~0.8 ~ 0.3 0.5 0.3 0.04 25
playsound minecraft:entity.illusioner.mirror_move hostile @a ~ ~ ~ 1 1.3
