# Macro: {rat}
$tag @s add mobs.lost$(rat)
scoreboard players operation #id mobs.id = @s mobs.id
playsound minecraft:entity.bat.death hostile @a ~ ~ ~ 0.8 1.2
particle minecraft:poof ~ ~0.3 ~ 0.3 0.1 0.3 0.02 6
$execute on passengers if entity @s[tag=mobs.is_rat$(rat)] run kill @s
$execute on passengers if entity @s[tag=mobs.is_legs$(rat)] run kill @s
$execute on passengers if entity @s[tag=mobs.is_head$(rat)] run kill @s
$execute on passengers if entity @s[tag=mobs.is_tail$(rat)] run kill @s
