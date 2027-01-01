# Bone meal: it likes you now, and gives you one of its roots
function mobs:more/take_it {what:"bone_meal",much:"one"}
execute unless entity @s[tag=mobs.got_it] run return 0
playsound minecraft:item.bone_meal.use hostile @a ~ ~ ~ 1 1
particle minecraft:happy_villager ~ ~0.8 ~ 0.4 0.4 0.4 0 20
execute rotated ~ 0 run loot spawn ^ ^0.6 ^0.5 loot mobs:mandrake_gift
