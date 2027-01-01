function mobs:rig/strike {ahead:2,range:3.6,damage:$WARDEN_SWEEP}
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1.6 0.4
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^2.4 run particle minecraft:sweep_attack ~ ~1.3 ~ 1.1 0.2 1.1 0 6
