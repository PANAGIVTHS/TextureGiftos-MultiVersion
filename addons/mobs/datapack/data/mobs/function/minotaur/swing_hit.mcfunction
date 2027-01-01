function mobs:rig/strike {ahead:1.8,range:3,damage:$MINOTAUR_SWING}
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^1.3 ^2.4 run particle minecraft:sweep_attack ~ ~ ~ 1 0.1 1 0 4
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1.2 0.6
