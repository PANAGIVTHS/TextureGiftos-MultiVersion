# While its chest burns: a ray that turns after you, but slowly
playsound minecraft:block.fire.ambient hostile @a ~ ~ ~ 1.6 0.6
tag @s remove mobs.locked
tag @s remove mobs.kept
execute on passengers run function mobs:rig/aim_slowly
tag @s add mobs.attacker
scoreboard players set #ray mobs.x 26
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^1.7 ^1.1 run function mobs:golem/ray
tag @s remove mobs.attacker
