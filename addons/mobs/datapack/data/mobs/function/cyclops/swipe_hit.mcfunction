function mobs:rig/strike {ahead:2.2,range:3,damage:$CYCLOPS_SWIPE}
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1.3 0.5
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^2.2 run particle minecraft:sweep_attack ~ ~1.3 ~ 0.8 0.2 0.8 0 5
