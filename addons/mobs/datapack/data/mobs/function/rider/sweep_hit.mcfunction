function mobs:rig/strike {ahead:1.6,range:3.3,damage:$RIDER_SWEEP}
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1.4 0.5
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^2 run particle minecraft:sweep_attack ~ ~1.3 ~ 0.9 0.2 0.9 0 5
