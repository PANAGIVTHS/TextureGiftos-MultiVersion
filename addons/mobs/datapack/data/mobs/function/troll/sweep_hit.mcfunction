tag @s add mobs.locked
tag @s add mobs.attacker
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1.2 0.5
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^2 as @e[distance=..3.2,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver] run damage @s $TROLL_SWEEP minecraft:mob_attack by @e[type=mannequin,tag=mobs.attacker,limit=1]
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^1.2 ^2.6 run particle minecraft:sweep_attack ~ ~ ~ 1 0.1 1 0 4
tag @s remove mobs.attacker
