function mobs:rig/strike {ahead:1.9,range:2.3,damage:$ARMOR_CUT}
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1 0.7
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1.9 run particle minecraft:sweep_attack ~ ~1.2 ~ 0.5 0.2 0.5 0 3
